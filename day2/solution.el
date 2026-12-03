;; NOTE: As you can see below, this is just my Emacs scratch buffer saved to a file. While the code necessary to
;; solve this challenge generally is present (mostly), I was really aiming at getting a result fast, not making
;; a general solution.

;; This buffer is for text that is not saved, and for Lisp evaluation.
;; To create a file, visit it with ‘SPC .’ and enter text in its buffer.

(setq-local _commands "yggvgoyggrgovrgvvogyyvvryyggygvgvvogovyovoggrrvvrovgyvyovyooggyvrgvgvrggggvrrvoggvoyogvvgvygyvgvvgyvyrgggrvggovrgvogrvrovgroorgovgggyyvoygrovyroygogogryvvgrvrroyvovyoyvvovyyogyyogvgvogvvgvgyrgvooyryrgovyvygyyrrvvvyoygyoyovyvgoryyrggvyooovgyvyoggvovyyvgororrrygorgyogggvryyryvgoorgvoyryyovgyvygogogvyvrvygrryogryoyggggryrgroorvvgrygovyvyyvgrrygvorgvooygygovrvvyoggvrgryvvvgvvgvgrgrvoygogvvvyvgvrrygvovvyyvgggvvorgoogvgyggyvvrovygyyorgvgvyoyvyvrorgryyvvogygggovggovvvggyoggvvgvgvgvvoovvovryvvvovgovgrvgooyovgoggyogvrgvgrygyyooorgogoovvyovvvoygvygygoygovgoyogvgogygovgvyggvgvgooyrrvgvggrvvgyyyyygrggvovrvgoryooyrggovvgvoogrygygorvrrrgovvyvvvogygyvygrgrgoyrvgvvrygyyogvrrgoyryrvrvyoyggyrgggyvgorvgyoggvoyvrvvorygovvygovvovvogyovvrvyogvyyrogyvvggvvygooyvggvgvvyvgoovvoggvgrvrgoyoyyovyvyoyoyvyggorvogyogyvyyyyyoygvrgggyrvgvgovyrvgogoorovgvvvgvryovgyvyvyoryoyggogorygvyrgooyvvgryyyrvyvvrgvgoorggvvgrvvgovoyvgyogvoggovoovgvgygvrvovyyovogoyvrvvgoyyovgvygvogyvvvgyyvrrrgryoyvogvvgyovovygvgggvyrggrvvvovrrorvvrgovvoorygvvvrggvgrvrgogooryooggogvoyvy")

(setq-local colorSequence '("r" "o" "y" "g" "b" "v"))

(defun sequenceIdx (item) (+ (seq-position colorSequence item) 1))

(setq-local distance 0)
(setq-local waypoint 1)
(setq-local maxLength 6)

"
At 0, an instruction of 0 travels 6; an instruction of 1 travels 1, an instruction of 2 travels 2, and so on.
At 1, an instruction of 0 travels 5, an instruction of 1 travels 6, an instruction of 2 travels 1, an instruction of 3 travels 2, and so on.
So, maybe we replace r with 1:

At 1, an instruction of 1 travels 6, an instruction of 2 travels 1, and so on.
Then, we can make a overflowing number system 1...6, and the distance traveled is always instruction - start.
"

(mapc (lambda (item)
	(let* (
	       (command (sequenceIdx (string item)))
	       (newDist (+ 1 (mod (- command waypoint 1) maxLength))))
	  (setq-local distance (+ distance newDist))
	  (setq-local waypoint command))) _commands)


;;; PART 2


(progn
  (setq-local counts (make-vector 6 0))
  (setq-local distance 0)
  (mapc (lambda (item)
	  (let ((idx (- (sequenceIdx (string item)) 1)))
	    (aset counts idx (+ 1 (aref counts idx))))) _commands)
  ;; Distance: 6 times r, and then 6 times 1 - each other item, plus something
  ;; interesting for the first o, y, g, b, v.
  (mapc (lambda (count)
	  (setq-local distance (+ distance (* 6 (- count 1))))) counts)
  (setq-local distance (+ distance 6 19 6))
  )

;; Note: r o y g b v
"I’ll just work it out: We have everything except b, so r, then v (+ 5), then g for +4, then y (+5), then finally o, +5, for a total of 19."
"Then, I noticed a problem: with a count of zero, we subtract six when we shouldn’t; instead of fixing this, I’ll just add 6 at the end."

" [129 187 193 260 0 268]"
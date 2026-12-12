# Usage : python3 make_qr.py https://TON-PSEUDO.github.io/drapeau-esn/
import sys, qrcode
qr = qrcode.QRCode(error_correction=qrcode.constants.ERROR_CORRECT_H, box_size=40, border=4)
qr.add_data(sys.argv[1]); qr.make(fit=True)
qr.make_image(fill_color="black", back_color="white").save("qr-drapeau.png")
print("qr-drapeau.png écrit")

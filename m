Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795986469;
	b=ssNhljrZXjbBGcy2ujT/ejFG2hoU/9eK9qlgiTzz0U3UMzmZuH+EvmT6z1Ejj8bb2/hY
	 q/f/Lay48kngJDvSppbV4GOlxpDybrkj8s1NxMSONrm8rpENEu2MZieLrzcOkfx3c9saf
	 Z86Y7xb02fCOgmv/VXd6G1Dne7U1BwZZPP9py9QHrpEDe1cBTlztuJ9TomWQFCepATCCz
	 +oNQ41AiHMZObnRC9VF1/efiUDltHQqKAOwUM1I6ac95z6i6I3EeaUCsRxR2axgpdJ4du
	 JpZAHoDouB5T7NukN0GUmlicHxHigMHOHSKo09sVZHJUjStdFdnZbqDYI92L9FoMRlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795986469;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fX2UK9Uq5GfYI1MRykwe0hY58pvpH+Yoz3hPwfvlTBI=;
	b=1nvkW5mFJtqviH9oISRXQNBZCjPwmH5KWxij7GmTEGMNtR1iuxFabUegnLM3NU0fNuhi
	 xpKKWWSXJELytVBixO+rXraitiyjZJuDMxtGdvHHMBTEcqfmH6TWWLdQUV7ZFf2Fl3I4V
	 JB+Z0uQYEcqIzMGAQMWy5PxUgSRMmE72v5Q8lzqJlPN2THem8SU+45HYaWyDmN58jpcf3
	 7YCwt+ZBrWsynewMAuZBaE58jLzI5omhgDN64GDQCi8BrGJLNTKhte1HFIDKjbbnWZ+lu
	 wQydm8Ji1MAh0T20sQR9wpVuoiTtPUwzKDtbiYCq750cjF/w3Im1NFrJbGcJ5DX/FRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ozoMKgVi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE185606A332
	for <linux-iio@vger.kernel.org>; Sun, 29 Nov 2026 21:07:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ozoMKgVi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABC771F000C1;
	Sun, 29 Nov 2026 21:07:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795986469;
	bh=fX2UK9Uq5GfYI1MRykwe0hY58pvpH+Yoz3hPwfvlTBI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ozoMKgViqgeZhTePoSnWp9wTELBCvY7BxCEQDqjj1SrW4vBN0HhpCaQfFItzPF5LZ
	 1zyzVlqFkJ0YlCqfeql8/c0QKMnlUWJlFhz/FScjP7gqmHHCTjS+WaTdPFLsmpkBSY
	 clWu4k0Ujvz5bIRMk3uSY8ewmyXocAM57vnVzCoPxsmezDC0TDpRC2+8MZEcMTXZI6
	 VYtTmOKWBv/60EiGJurRwYC8GI1yF3tIwLcYFfUhI7k1qb3lkx1SMmGpz42fSSaOcs
	 XxGWAXyskOxIqiPX+x2zZndbvK5syYW8Ma2qNNDnATBb8r8jpBfv8H1CehY9gde8yB
	 CVQh28HQrRV3w==
From: Jonathan Cameron <jic23@kernel.org>
Date: Sun, 29 Nov 2026 21:06:30 +0000
Subject: [PATCH 19/25] iio: accel: mxc4005: claim direct mode for raw reads
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-messing-fixes3323-v1-19-f01aa73aa628@oss.qualcomm.com>
References: <20261129-messing-fixes3323-v1-0-f01aa73aa628@oss.qualcomm.com>
In-Reply-To: <20261129-messing-fixes3323-v1-0-f01aa73aa628@oss.qualcomm.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Tomislav Denis <tomislav.denis@avl.com>, 
 Matt Ranostay <mranostay@gmail.com>, 
 Abhash Jha <abhashkumarjha123@gmail.com>, 
 Petre Rodan <petre.rodan@subdimension.ro>, 
 =?utf-8?q?M=C3=A5rten_Lindahl?= <martenli@axis.com>, 
 Dan Murphy <dmurphy@ti.com>, Sean Nyekjaer <sean@geanix.com>, 
 Tomas Melin <tomas.melin@vaisala.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Lars-Peter Clausen <lars@metafoo.de>, Leonard Crestez <cdleonard@gmail.com>, 
 Peter Meerwald-Stadler <pmeerw@pmeerw.net>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dixit Parmar <dixitparmar19@gmail.com>, 
 Matti Vaittinen <mazziesaccount@gmail.com>, 
 Stepan Ionichev <sozdayvek@gmail.com>, 
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, 
 Joachim Eastwood <manabian@gmail.com>, 
 Tiberiu Breana <tiberiu.a.breana@intel.com>, 
 Maxwell Doose <maxwell@maxwelld.cc>, Tomasz Duszynski <tduszyns@gmail.com>, 
 Alison Schofield <amsfield22@gmail.com>, Christian Eggers <ceggers@arri.de>, 
 Andreas Klinger <ak@it-klinger.de>, linux-iio@vger.kernel.org, 
 linux@analog.com
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1729;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=IURCAxQYMCybKz/ilMtmT9rUj0PbBxuRtMIClkTrcs0=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDJPbZ+I4SEhKom/Qc6RElo0mBIn0B/GeXNf5u
 lfxZ70rrxmJAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawyT2xEcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiNT0D/9x00aZ9rDH/KR7cLT86Ky4blnYfBtZYxazhNjI2I5Lp2g
 UCJvg4c0cpHKwlF2SaU+WkQWI7dv96qL9J4peA1wHgq6CRXcAtDmj8GZd5fzaUUaNcA6vPaQem9
 KFCsMojrxuQBZGrKFs56uvCH9mq8AN+ASG35S/NKQZqAB+K1iD/yNNVYh8QhYDzX2MxTXXZlXag
 G49TtzxryrdzUt6njHQrSR2HNsuoHAMiSnaKXGgRGcSnuU2rBJNhaS5YFyLUwql6ra8Rt6D5+80
 k/3SZbyNaICdA39m/ngXPPUl7v8H1IadwvLE7IPWXR+08DXOC5KI+rhStGIzPlXyfy+nhlcN+5h
 GDUhBWXvUcsn/PFprpQ6Dh93QtOKAkKaZ4+USoc3NgU5nL3egmSwrJFQ6B1F0RS4FmYK1Tw6cHc
 kKFKTgUR2fe27yVoODAsvKij8XrH6OZeJqN+FNU9CFpHSzCAIh8isfFd6EPIrantpOvmXNu+UU5
 3fsy8ggrpojC5IJV24QsttgIbJnTolzmSleIPjLJcNUAH6rKEjUSRPa8VpGhCZlzoD5lbgMpWhk
 xlRbjN5PfeB3UKlLFOfSUYbgOeFX/nz0upjFYw8N0faH2TkNCdENUxm+hxWUx71pm/kSaawo9QK
 EoIlLsGIPWzyNMTtwIaOTuP/1dXHQtDlGyZyWmQ==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

read_raw() checks iio_buffer_enabled() to refuse raw reads whilst the
buffer is in use, but nothing stops the buffer being enabled straight
after that check, whilst the read is still in progress.

Use IIO_DEV_ACQUIRE_DIRECT_MODE() instead, which holds the device in
direct mode until the read is complete.

Not marked as a fix whilst clearly not behaving as intended it is
not immediately obvious why direct mode must be held.  The two
read paths both do bulk register reads but there seems to be no
stateful activity involved.

Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 drivers/iio/accel/mxc4005.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/accel/mxc4005.c b/drivers/iio/accel/mxc4005.c
index 2d4d09377397..995aa62eb397 100644
--- a/drivers/iio/accel/mxc4005.c
+++ b/drivers/iio/accel/mxc4005.c
@@ -5,6 +5,7 @@
  * Copyright (c) 2014, Intel Corporation.
  */
 
+#include <linux/cleanup.h>
 #include <linux/delay.h>
 #include <linux/module.h>
 #include <linux/i2c.h>
@@ -228,8 +229,9 @@ static int mxc4005_read_raw(struct iio_dev *indio_dev,
 	switch (mask) {
 	case IIO_CHAN_INFO_RAW:
 		switch (chan->type) {
-		case IIO_ACCEL:
-			if (iio_buffer_enabled(indio_dev))
+		case IIO_ACCEL: {
+			IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
+			if (IIO_DEV_ACQUIRE_FAILED(claim))
 				return -EBUSY;
 
 			ret = mxc4005_read_axis(data, chan->address);
@@ -238,6 +240,7 @@ static int mxc4005_read_raw(struct iio_dev *indio_dev,
 			*val = sign_extend32(ret >> chan->scan_type.shift,
 					     chan->scan_type.realbits - 1);
 			return IIO_VAL_INT;
+		}
 		default:
 			return -EINVAL;
 		}

-- 
2.56.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661422;
	b=KBNreImG2e2TwDQWEZHv8Klp7knflQ/J1b7mkCjsnSd40ffO0w87igWdacGiohT5OuCv
	 C4cmsZqhkSQQ/n1dc65gA4TM9me8SxaG2r9VYYKbDWPcBADB9qHxWu4SbWLHZMWjCu5rz
	 qLTAjZa1LgEGkeDdSClA8WPs35GDbQns9kvTtMm84rtcAZDmyWrRjGTgbky7P0Cy2msC2
	 sGenn3CMugxAaY0u00AgfzEfnhl/4Q7xBGG2NYN15SA4qzLID4vouRy5x9KJ1al0v3SVe
	 VJlhalAopvJngS3Vz35xBJ7RHuIH6LKmKhDe4Zyp66EBzky/vygVfMtuu3uhhoopCWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eyiUGMlwjikOkkBJmM/I0YcUvWOhrRR+xGLevAYvp80=;
	b=WhDkP27metlkG8x8tEaF+fRgKlVlRbjGcU2s6hrTXFyA2orxQIX0JyYTnukftm9NSt2V
	 l/WCoWSTWRGmAXLoiXM51/6bAafN3M4LXw1415xCAuEdT/iC+ncmNl6EBC3FnuOn3YLV3
	 vFqsivQSMk7SZrxMsUmBD/Ub58q4gwUE9ElFHa2gXE9L/36X+AkapQJQzKakTk7YJhdN/
	 ZC7O5m+1Q0KC5+a5n4GGq+FFZ4pcEVYfbpEp3YS/4KqXZDXfMZH30GRbFQRhu4wGb9xLj
	 I1LxCJpv2PTLOljrsPH1S6+xKLgRBrAyXt4eQckxOsKI+s3/2W2AuxHKtLriaz0osiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ykwqn6f2;
	arc=none smtp.remote-ip=74.125.225.64
Received: from mail-wr2-f0.google.com (mail-wr2-f0.google.com [74.125.225.64])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19978606A687
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 20:10:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19978606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ykwqn6f2
Received: by mail-wr2-f0.google.com with SMTP id ffacd0b85a97d-4f091697ed6so1315285f8f.1
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 12:10:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798661420; x=1799266220; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eyiUGMlwjikOkkBJmM/I0YcUvWOhrRR+xGLevAYvp80=;
        b=ykwqn6f2qgqZ2KxCCoyTEazS2A2WoZ9fAt5T1bfPQgudaArNV3LHvaOjyC3OvinMY8
         TRnYAFxJ9nedzRBXybhrBNyR59K0JAXqicmyCRYE3RpiBVjvcTFACqOOphflSmTlvatT
         iAEU2sVTWYiKhOEZNU/amHj4LzfhgCCUgxhULEjuS1swQS9xW0RC6+CoxrMFD+HeLvlI
         GOtR+wmzhOygJLzb2wxJq+4qGWRajkBY4grL5BA+83kgwCPNZ+D8Um61zZMJe1clc8t2
         AlWuXOlqHHkhhpjZc9fxZUV5vcFVBvb+fUxtFr915VQEvIcXFYHDb3QvtTSy+zuLgoJ+
         opFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798661420; x=1799266220;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eyiUGMlwjikOkkBJmM/I0YcUvWOhrRR+xGLevAYvp80=;
        b=b6agJ48zFoLjCqdtJjmY9AdcQ7LzwYzf7Bk5cs5FWoOMGSBjjuq3zNzvarK52hLRKH
         DBtYyBRcBNq9Dn3SkYWOo6efrpJLFJjMVVRZpF6SM4W+1gtcQVhDzz+nthzsjLUoThlr
         PJD5ivfFQzVAbvH+IGIV47UqtCF3nsfNNEkJjdxKbklosjcRbAJZB1TVD1EaoHef12LZ
         JnQSg0OV0WIN05gDBKe+g8YjHW3G8GmCd053uYLKt+IjT2pA+yhNT9nrplDzXbtE4o4n
         gRH9hQ1lpWqZAnhTScfPbGcq8DDvBr4Myn9bbmmNxMljxYMyZ/FHDy/WwsyWFGiVzFqq
         e0xw==
X-Forwarded-Encrypted: i=1; AL+hErHL+kxP8LZES/wZTI+6O95Uwh/oJoUvL2zU1yU6vqdg6wx7a8FT0iAM8XyQfoYnC5ACwW4gagAYfDw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSHflRzC2OQg4XLHz5tPvosDLAQ+PaeKVVZR9lGExq7pHFozS9
	THf2HTmjzopbCf75X45oiqFtqrLxB1jDnTwNh/SzoA7n3YLsWDbjMJPW
X-Gm-Gg: AZFdTZcF97aAaiM6Qsl1cdoQB0nehzJpIObcFSxKB316tlqMzfUIFpq+4aaikn0bvmU
	wDl+x9FGJPEEyvYMnaF8xbpBGIfuhTeBUvAPXtAqILT2EEPT1NhIGDxBf6on9O+QmDTEXWyvfNW
	JRHKx7g3Uce9nVvWFMvVPGeBHTHOtE5IUeHFSfOvEow63QgX5szLr9/8Gs1dW6ifz7THKtIREwA
	scdSOZZgmBAmo3pVoZ5CJRXLR3LWgOrJqU081ghGbfKKoVAIA+d18uwgqHPde3vJ/BDqr10U8kV
	XgdbZfe2eg5Ib9dWboNmxctJwlgUihfZWAbFX5J4Eluaj3hzvB3BuaHSHP6yLdsheyhfAjoCGJN
	YAfHj9cWiY11k32rwviqmx2R8f+Xy+QWNt9NSelBfDKrzTgFMZypCktLsShZjarMYn1BUtcetaD
	QXvgh7eu6RGsJynpF23fnezCuiRMP6eUO9vOtq4TnT4Bd5e4FmwYkOojHFWcXvfYQ6WtF4qOs9o
	W/wdUJfbfnudW7UKxM/zBy47RvLGQM/aR9Be4zqAgZZJB+RbMGnRRT/HZcvccmT0fdcs2bu1vpf
	3sDgpQLNN2jRD74UjPfGi2hztXGWdgeDHMOtP4KJt++H/kE=
X-Received: by 2002:a05:6000:29da:b0:4f1:4e5f:a525 with SMTP id ffacd0b85a97d-4f14e5fa7ccmr24087274f8f.12.1798661420459;
        Wed, 30 Dec 2026 12:10:20 -0800 (PST)
Received: from bayram ([151.250.255.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0bcc1ee7bsm55476317f8f.8.2026.12.30.12.10.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 12:10:20 -0800 (PST)
From: =?UTF-8?q?Bayram=20G=C3=B6k?= <bayramgokdev@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rui Miguel Silva <rmfrfs@gmail.com>,
	linux-iio@vger.kernel.org
Subject: [PATCH 5/6] iio: imu: smi240: Report the scales in m/s^2 and rad/s
Date: Wed, 30 Dec 2026 23:10:10 +0300
Message-ID: <20261230201012.1070-6-bayramgokdev@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261230201012.1070-1-bayramgokdev@gmail.com>
References: <20261230201012.1070-1-bayramgokdev@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The IIO ABI defines the units after applying the scale as m/s^2 for
acceleration and radians per second for angular velocity. The driver
reports g and degrees per second instead, which is off by a factor of
9.8 and 57.3.

Convert the scales, which follow from 2000 LSB/g and 100 LSB/dps, and
report them with nano precision.

This changes the values user space reads from in_accel_scale and
in_anglvel_scale.

The problem was found, the fix written and the checks done with the
assistance of the AI coding assistant Claude Opus 5.6 (Anthropic, model
claude-opus-5-6), operating as Claude Code under developer supervision
and review. The values were checked against the vendor's product page.
Build tested only, no hardware was available.

Fixes: 99918e786a76 ("iio: imu: smi240: add driver")
Signed-off-by: Bayram Gök <bayramgokdev@gmail.com>
---
 drivers/iio/imu/smi240.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/imu/smi240.c b/drivers/iio/imu/smi240.c
index a9d9600be..1bdbd174d 100644
--- a/drivers/iio/imu/smi240.c
+++ b/drivers/iio/imu/smi240.c
@@ -60,8 +60,8 @@
 #define SMI240_TEMP_OFFSET 6400   /* 25 * 256 */
 #define SMI240_TEMP_SCALE 3906250 /* (1 / 256) * 1e9 */
 
-#define SMI240_ACCEL_SCALE 500  /* (1 / 2000) * 1e6 */
-#define SMI240_GYRO_SCALE 10000 /* (1 /  100) * 1e6 */
+#define SMI240_ACCEL_SCALE 4903325 /* (1 / 2000) g in m/s^2 * 1e9 */
+#define SMI240_GYRO_SCALE 174533   /* (1 / 100) deg/s in rad/s * 1e9 */
 
 #define SMI240_LOW_BANDWIDTH_HZ 50
 #define SMI240_HIGH_BANDWIDTH_HZ 400
@@ -430,11 +430,11 @@ static int smi240_read_raw(struct iio_dev *indio_dev,
 		case IIO_ACCEL:
 			*val = 0;
 			*val2 = SMI240_ACCEL_SCALE;
-			return IIO_VAL_INT_PLUS_MICRO;
+			return IIO_VAL_INT_PLUS_NANO;
 		case IIO_ANGL_VEL:
 			*val = 0;
 			*val2 = SMI240_GYRO_SCALE;
-			return IIO_VAL_INT_PLUS_MICRO;
+			return IIO_VAL_INT_PLUS_NANO;
 		default:
 			return -EINVAL;
 		}
-- 
2.43.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551421;
	b=z73kDXFI3wFY5KFF6jQ6+sQ+m5lW06n92YW5TswUo+U6uCq3jIrkawxvvxOowXcr2LyJ
	 o9blQ1GtwygOW80wIaJTcaK3wLliBOGqkxhsV9i/xFKOCQsgvej1L9wKyP0Sc97j9dMfL
	 ONEzrZ1+JNJng1spPEvVMSxuW9siZtUle+F4Xy5EIaDKkcalzkmQYu/1NewafOKFcbcIS
	 iiL7ZLbiMP5fYdvVVNGMrHzRa7+0wp+yC9OzDywRxNblb5pGYqUba8/MQzaaVhKY+2wy7
	 oPgbdrm1YtVgozKG/l00scmEBy4fbKHmYcQ7ehylPXKfjzWMJvaTV4jPZLBLi9RWOWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=M4+ucG24lhoidgNa1k5SiKa+GjiZFncT7qqFpQeczpA=;
	b=kxiQmKokGF7O7mW86hBNNMsCxnnptiD6mMCmWcrwIbqnb7QpCdfWtbBrdOyWm9Q7SUgs
	 snt25PbrNlWRXwxihxqVS9GP7of7cmx2uqjPwk8UuwwKy/UbZhhxy3w92Vhr3kPlyZ0Tq
	 1Z+b0wIuHL6GWfo89C75n7KEgIEkb21jK+UClFj0tH9CKBCzAl+n6EXdvUN9raFf+VjEa
	 N6n5SA16aberNW5YQBrjSqxg1kug5njF4PngRs8VFxr9W2MDx9ImhN3wi/XcRK5HJC+KV
	 KOGyIvQBlOcDNc/SgKJDUK9oP1Y0KlAvJncAhUD1MiFGvu/20xGCklns1ZWg+sCEpgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yHwAEcHM;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D10606A321
	for <linux-iio@vger.kernel.org>; Sun,  6 Dec 2026 10:03:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2D10606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yHwAEcHM
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5bcdae234ecso2406916e87.3
        for <linux-iio@vger.kernel.org>; Sun, 06 Dec 2026 02:03:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551419; x=1797156219; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M4+ucG24lhoidgNa1k5SiKa+GjiZFncT7qqFpQeczpA=;
        b=yHwAEcHMPgbagcXA8Pf/XFruMhi5kB59uZa6N/wnpatpgoyku0zesrsO2/ljLMRcom
         VpU45smra0xWQ3+h6aBMkFFnZb5aAKx8AIcRFp0lfz8Gjhuq0qmK3AA700sdjV3R/Q7W
         p4+rARKkmibp4BVuTboiaMjST8cTG5kelKONukNFKbuIfVhOCH3SEwIJ4YWrq00MkXEU
         Z1HSYCibe5ydc/hyQG2xRZbMxjhDVZef9s9Dl7NBMx4fQVgtKSJVTJBWsRoJQEDorWgw
         BCAB9sdpnW14gLtTaW7Rn9eLC1zfaYGW18kMSz7vA+mAsMsLAqH13+Qa6oLqdZ3iqOLD
         zjzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551419; x=1797156219;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M4+ucG24lhoidgNa1k5SiKa+GjiZFncT7qqFpQeczpA=;
        b=zG86pQLeNXcCPqQ0OgOhQfZVuKnZRIpx739xmTH5scuZ89/f7CnEqDPPst918az21U
         uYda94prIsg0Fb26lRzIbjoFAAWTyolTMLTQCZvSBNVFdYNAqYDs+G5I3y3EPu2Gl619
         1N8txsyvLqX0hLk4Oh3oJlaG+fvRdocN/vyLkBNG69kfrX5A3+OBVAAaUCEEJBoccvn9
         6rRYdx6Ua2llKAE5K6ApPafcpoerhQO+iHfermARi0QYsx+2VBUrMpI1ACKsPEtyv0un
         GsCHOT3A5Dp7fku90bbe8Tdh+FOb4v0ndZYK/xkqFJt4dNfTk2vIM1JWxkDZAwwv+PJM
         Z9wA==
X-Forwarded-Encrypted: i=1; AL+hErGRJ7qIT/BEa2I4/G6yHACaoQAHGOhUhdQf7Kyrtv+GsSDpF4dKISTGxhHU3qsA13bwAy6AUB50hLU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRnkRMNZHXVHsRN0gkCsFANzih2OcOAGKlK5QHipMCGy0hoJFA
	sbRhX26qfnKM2FbSCu8Ub8j/G+UpB/szxWrKjIt6HFGNoeqz6enS+cvI
X-Gm-Gg: AZFdTZdbHta+NHScszDnCw3Q4J9NYvCWCj/vOF5zFTk5XpU2G8D/RoRvxyAFp4t937E
	+ZQ1m1B23mFQvluJbBWKpTQp0nwIkycn2vCe2jo/kqmNjThgGp+N+m2X6bEDtVzCjegj9ClPNFM
	gpc1wJAWI31SgZ9RUIJ7C5YcrTpBOL44deBBIJ+U+bsCXmf9aIH+bkrrnOXEkTfsa1Oyzfj4wHI
	4B2F/Fa9KcvPASVquHkAvDcfJbeUXPY09X0B3ij+xPkZMggyXDvBm53bjwsnAmUJ1hEVn3ewbJx
	7lS07JIqjP8hUPlZhquMd8WBi2AVtH1+87E/SpFYjQZblX2pZM2RsndSfGrguxUFQjMmZgXRFBm
	Nl85L+39TJhkkKA4euGyxcNAKNmD2v4h/OuS3cw/4/ewgg/cLjOVk1+XMlu92DljEC7oxR7bmm5
	Y7/T0KV9qLklvkXgNtyXhPmA6rpdH9LBiazSkYCaFDhDgdvByVAYNT2NkqRpPKI+FscNQlmlCJa
	2PVer1+mZhzu4iJFtsERd7NyU8hKP+z1lg4D85sIsUv2lz39dXjU3NjE15EX1ybSuU8nwxdnOEp
	CbaPb3IvsfcRiLnS8WZghmN0xs30P70ceNr6G32REPf+32k4sMzMTy3G4t0O19WYQ0FbV43BlQm
	eR/mray3tNXsrGcbCeQ==
X-Received: by 2002:a05:6512:2588:b0:5c3:9bcb:7f58 with SMTP id 2adb3069b0e04-5c39bcb81d4mr198592e87.17.1796551418745;
        Sun, 06 Dec 2026 02:03:38 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3849a69fbsm2223243e87.10.2026.12.06.02.03.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:03:37 -0800 (PST)
From: Rupesh Majhi <zoone.rupert@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Eddie James <eajames@linux.ibm.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Lucas Stankus <lucas.p.stankus@gmail.com>,
	Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Petre Rodan <petre.rodan@subdimension.ro>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>
Cc: linux@analog.com,
	linux-doc@vger.kernel.org,
	linux-iio@vger.kernel.org,
	Rupesh Majhi <zoone.rupert@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: [PATCH v4 4/7] iio: accel: adxl372: use iio_access_debugfs_regmap_reg()
Date: Sun,  6 Dec 2026 12:03:23 +0200
Message-ID: <20261206100326.45569-5-zoone.rupert@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206100326.45569-1-zoone.rupert@gmail.com>
References: <20261206100326.45569-1-zoone.rupert@gmail.com>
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

The debugfs callback only reads or writes the regmap of the parent
device, which is what the core helper does.

Reviewed-by: Nuno Sá <nuno.sa@analog.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Rupesh Majhi <zoone.rupert@gmail.com>
---
 drivers/iio/accel/adxl372.c | 15 +--------------
 1 file changed, 1 insertion(+), 14 deletions(-)

diff --git a/drivers/iio/accel/adxl372.c b/drivers/iio/accel/adxl372.c
index a880ff4bfce1..cb9c424d3298 100644
--- a/drivers/iio/accel/adxl372.c
+++ b/drivers/iio/accel/adxl372.c
@@ -806,19 +806,6 @@ static int adxl372_setup(struct adxl372_state *st)
 	return adxl372_set_op_mode(st, ADXL372_FULL_BW_MEASUREMENT);
 }
 
-static int adxl372_reg_access(struct iio_dev *indio_dev,
-			      unsigned int reg,
-			      unsigned int writeval,
-			      unsigned int *readval)
-{
-	struct adxl372_state *st = iio_priv(indio_dev);
-
-	if (readval)
-		return regmap_read(st->regmap, reg, readval);
-	else
-		return regmap_write(st->regmap, reg, writeval);
-}
-
 static int adxl372_read_raw(struct iio_dev *indio_dev,
 			    struct iio_chan_spec const *chan,
 			    int *val, int *val2, long info)
@@ -1221,7 +1208,7 @@ static const struct iio_info adxl372_info = {
 	.write_event_config = adxl372_write_event_config,
 	.read_event_value = adxl372_read_event_value,
 	.write_event_value = adxl372_write_event_value,
-	.debugfs_reg_access = &adxl372_reg_access,
+	.debugfs_reg_access = iio_access_debugfs_regmap_reg,
 	.hwfifo_set_watermark = adxl372_set_watermark,
 };
 
-- 
2.43.0


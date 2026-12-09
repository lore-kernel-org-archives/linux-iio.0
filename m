Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819371;
	b=ZZIteQZ96+DGdWdhWCPVtIlAP33JvfN2uOY3FBw3Ib9ltKIQ8WtfZJjbAEKf1JPm7vS7
	 o6+5ymJlnGnRmnNv6UxSgq2c25wiAuf+sdxTSbFUXsRrRPjv53rJQdg8/nBDoY9sBtMUt
	 BTLdv7d5qSxb+ahRvlM/1b+mBSITuxO54NCO3k5eX7cu5VKh3dPKrjgofs38YWmvpCet7
	 f5n+IZtuIEz1CEJuhYIwlsfCWUI+j8jAKFBL1Nb52KX9nliRsZXMou6ZESX9wED2Lx1A9
	 CsVC9Rjrm5jvjsWeIGbWZpXKlqbCpKhNXGKwHjIzrdQhz6UFpjepPN5nYr6uuK/eblw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IYcUJxmQSy6bYazNz0K0K82Z2YJe1qRKUJb82VZsLfs=;
	b=qvqQW3qEV3DXWYwGv4kV+qI8etHuw1PvC4CYlwHiTaEW9HJYDY15s5R8szQGlHv0EV5f
	 uIMntwDuBwP9xY+pnOGO/HdBFq1ZlgrxauhgBKST64LAkpNlDxGxtvuQkobkvMwYXBBmS
	 bctXFjbE3MwgVXVymF5vtVWMfiOsppjEpe53T4aikKvmNpzJdrmQhnsjLOBrs4zYES7gx
	 HQbU366d+MFFwf4iQxnolY89N46C/FUqmYOP0hkipzL2ZOxP1W5JyMEvj23+ay5uelhpM
	 pG1I+FJkqTdwJSU3UV2q7yJfxg1Fvf2VOD5tl4uvEfB/0ccpoWQnO6xkGrRYv9sZIGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kpc6oE6t;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D7C6606A338
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 12:29:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D7C6606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kpc6oE6t
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386d1859e1cso808209eec.0
        for <linux-iio@vger.kernel.org>; Wed, 09 Dec 2026 04:29:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796819371; x=1797424171; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IYcUJxmQSy6bYazNz0K0K82Z2YJe1qRKUJb82VZsLfs=;
        b=Kpc6oE6tB+ZksKkvX6PudQmvY3GcCENU6GciP3ld/DXF9iwt56Tsuixy6ar5t2H6R6
         88eIpbzvpo9qsZGrn+jQSKPJCjYFJxPNqmmW3Bgsp4Ef+NeclwBZed6nPI96RZk3rHJY
         +VlO0ZIwfKPiCAHGCVwIiX4r/vTYcokvHFqRg48aHPu6e6XUFwjE1SWDSgvU1NDeZGdm
         phFvo5ApGT3SrYa+LRJClG37zOBEOvijIWn5PXql2jU++PQInK2StejnNzYDEepVHb6e
         HiJnpKM5cBTKoiShQ4+nez5xXKu0I7bJcNmkVC6bmJN2gT6dSc2y1UDGZmtBAo9I56A/
         WtqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819371; x=1797424171;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IYcUJxmQSy6bYazNz0K0K82Z2YJe1qRKUJb82VZsLfs=;
        b=DQwrxb5AGOWzpso7eowXvjOeY1x28i96QcRF5iFOZF42FKA3dzSu4D9WZr9IEJXb/1
         LrWVRHRUpZhp1XRqk4fQaQUXqcaYr01bbY0gW83mxNLOk7HhJoCTluNNeS93m1ZnOBHs
         evhz6lwwtZEhH4A10p6d0uV/S5yoVvOdGuJCdonYBrQH5U1uecqjroVrSkMbIwyk0VBI
         dw8zlanLLnSagOq9OLeONHJ8QAdmnTBXjWfe//pu4wyqxS4hXuNQDdxmgpcP0hQv4Cv2
         xbBfr5BDMk3ksN9YAo8Ii+4vlocq2l013u2tA4e1b10fxhErlwZQfETEKpBk0tlna01R
         pT9A==
X-Forwarded-Encrypted: i=1; AL+hErGIrjwN+r0/pGiFr58bVJw2B79wMC9o11PadUCwDVvd4q+ZsjiS4xeQE2Icdd+IRM+6nkNC8a2yUOY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQU4rAYLPJRWOBWh5On3FJlTn4W5LSwagT+NxXorRH06f+AtSi
	uzWM6C52fSitajJn22EH9OyipMArkxi0kvNzUCcNS/bZWsH5cjDYLjUX
X-Gm-Gg: AZFdTZfwHg7ZQuzGISUJBK6q6eMpZoJBiRq34k3M0sN2JBr67PzLQpGAqLOySIAq/00
	Y5/MLK4L5MrdoDJAkDVuTjEvy1KBUoTrplHdgogj/o06cWYc+HmxD4RWCD54IQ4REaA2suNqLoa
	yWfm+7IxhgnaIPko7JH4RA4fwsPsx3Zqa75Q81KV1NemZQO8GDWT3PhmOtaUNWfIBee7uP09tes
	2NsWazeY6L1oCshD01BhC572+N9MFLJSABI28qwuT0v3dXcwIHvI/Fs1kagWlsckl8QFRUTvXgR
	gwliBi0L/0G+ECJ/KqeXvJfuoKUS46AexHiNHaO8/D65ZXiaXhOxtQO/m5jd/yWTnWZc83PhyXB
	h837aJhlvBPxKwJfnvvgvLnnAmJzXl7WFhnaTQoHAoUYLHteHYeEFi+MJFzBAuRLUIgzIW9xg7f
	/+L9IpICQ0CPEUH7lIpvLI3tiDZ0I2UbkWGq3N2D8hZih1Vdd1zeKLwiADEM8SwXgvbE5Y1u1mK
	g8f/BRhTHOGC04Iso6q2KzuwTh3sh9I3BQIJ+IrmDlWa/sBLSgqfhbiH+lNq+MoYLruyF391Gjr
	+ysSvFdSt6rkrFsGc1zV9eGb45kuSQb2ckmRBNjbJIoSUosrqIEOO1A9eCvQzCfL5pcVB8U=
X-Received: by 2002:a05:693c:8110:b0:387:3d8a:d7f6 with SMTP id 5a478bee46e88-389abb3ddd2mr5245160eec.0.1796819370579;
        Wed, 09 Dec 2026 04:29:30 -0800 (PST)
Received: from localhost ([2401:4900:1c6f:9276:7ac0:1dad:83db:ca84])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becad15fsm8806498eec.2.2026.12.09.04.29.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:29:30 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-iio@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux@analog.com,
	Marcelo Schmitt <marcelo.schmitt1@gmail.com>,
	Punnay Sharma <punnaysharma805@gmail.com>
Subject: [PATCH v3 3/6] staging: iio: impedance-analyzer: ad5933: fix settling cycles readback
Date: Wed,  9 Dec 2026 17:58:58 +0530
Message-ID: <20261209122901.168754-4-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209122901.168754-1-punnaysharma805@gmail.com>
References: <20261209122901.168754-1-punnaysharma805@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Read back of settling cycles does not take into account the rounding
that occurs due to the register value having an integer multiplier.
Store the adjusted value so that readback reflects the actual hardware
state.

Fixes: f94aa354d676 ("iio: impedance-analyzer: New driver for AD5933/4 Impedance Converter, Network Analyzer")
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    v3: shorter commit message, mostly Jonathan's wording. The 511 and 1022
    paragraph is gone, as patch 6 puts the register layout in a comment.
    Code unchanged.
    
    Tested in a virtme-ng VM with i2c-stub. I have no AD5933 hardware, so
    this checks the register value with i2cget but not the real settling
    time.
    
    Before: 1023 reads back 1023, but 0x8A/0x8B hold 0x06FF, which is
    255 x 4 = 1020. A write of 513 reads back 513, but the chip uses 512.
    
    After: 1023 reads back 1020, and 513 reads back 512. 1022 and 2044 read
    back the same as before.
    
    I also wrote every value from 0 to 65535. Before, 1021 of them read
    back a count that does not match 0x8A/0x8B. After, all of them match.
    The values in 0x8A/0x8B are the same before and after.

 drivers/staging/iio/impedance-analyzer/ad5933.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index 0d195ede2fd3..829e3be8c86d 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -429,13 +429,17 @@ static ssize_t ad5933_store(struct device *dev,
 		break;
 	case AD5933_OUT_SETTLING_CYCLES:
 		val = clamp(val, (u16)0, (u16)0x7FC);
-		st->settling_cycles = val;
 
 		/* 2x, 4x handling, see datasheet */
-		if (val > 1022)
+		if (val > 1022) {
+			st->settling_cycles = round_down(val, 4);
 			val = (val >> 2) | (3 << 9);
-		else if (val > 511)
+		} else if (val > 511) {
+			st->settling_cycles = round_down(val, 2);
 			val = (val >> 1) | BIT(9);
+		} else {
+			st->settling_cycles = val;
+		}
 
 		dat = cpu_to_be16(val);
 		ret = ad5933_i2c_write(st->client,
-- 
2.56.1


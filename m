Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661421;
	b=A8p3BZEb45Rl/qs0eyuivM/TQDCKSNma4PiNgHwLIbjMoAJpG+zaAP9XbNRrfjwQ8bG6
	 KdSY9s9rPfdas22HIk0hOFft3+756LoaqnQzW+pDHDoEfj128uteCiN0CdKUqRdiy5Xyi
	 BMVB8z5h/hBxoHdJFZT/fsonI9LsVdmi8I4DgglZoBAuLnrplC5HYAY1pf302I35KNzlV
	 CubjjPCL1+XBplAftc4o6kRe3TlGSPndAA4mqel/bQynHe4+YRQ8vXLk+OdHBCIFa4/CB
	 Z2yL+3pDLL7ppKrpPjgsZTYcuic+Fbl58m4Xrl7ySg1wIy25O1ylie+nNki54bdAs3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1rRkGeOVwcOKBM+/OazqODut4RQGcqPDq1ZZVi6Srp8=;
	b=SyyFw2CN1gdHaz4BXKC2wM+zw0xpupZl3ADz8wM8odBoI17xsof/RlH/r1VY0HEF7OQU
	 yigQCSvk/zqAxvgtB6dana/LDaX8Cd2tu5Nhdezlull68kPB9l3ZWsK4JCT4jA/IUJ4gh
	 I2nt6MhoGOLXajLEMTqa33LqUH2lA6ulKQs2Pf//eWxOhA/DppF90d7eiSMBKZhKK1SGQ
	 aoxygfNYVAGgvlB43Wq9M4JPajcHXy604eCGDfQHYEGpaQpxz6p2t9dwIfOrxh4DvkBjX
	 Ny2V+JvmhSjV1HZsCYYYAzDIouXpFn0h455e2RZN2FvRB1OfkEeM37RPdMIw2w72HdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o1p1u7Kk;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07917606A31F
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 20:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07917606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o1p1u7Kk
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efb90d8790so4823627f8f.0
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 12:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798661419; x=1799266219; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1rRkGeOVwcOKBM+/OazqODut4RQGcqPDq1ZZVi6Srp8=;
        b=o1p1u7KkTVGL1ndxak7PcnKs1g7CtP2KWnHUBQ0HsdcFmPjVPW0xnQdBQ3mXuheh8G
         Pk8mV3L+a4ai10IQ9R9x+a8/nEETM2alGq95dONZ2wQtDi1yoedwVSXYSrLJCj5h/z35
         Oby2nGmv9q1wJWgPuYe6QOC19N9Gf7xd0hKGd79DQMmn3qtkpwxX9HvCioGa0JaXpHaN
         hxuyjOcnJV5VBYjfs1OPdudxHCOzuqfs9UkvhqIWKmPk8/KJoDwKn54Weo5Ql+LVE2l6
         V/imQJNQ0dcoFzWdqc7Ft4xtdaK4NnbPvmNpM1zvveo2q5fUPcnEVKwF4hte9n5OpPMf
         XsTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798661419; x=1799266219;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1rRkGeOVwcOKBM+/OazqODut4RQGcqPDq1ZZVi6Srp8=;
        b=0gvEeYOg6/TZcy+B8u3CCCYV+NV3Bmgnw4uKc5rfXldXa1VoFLN/h6kQhIwUUrKXCV
         CFr+YwuQosAYt2kkz4iUuSkUYrSXQn1nknT29Hl/MD9SWnHvmaj3qUvISQuKGa3wmduA
         Uok3NWqB/UAFe70DTN6rkMW5ahbSj3i8OmbkAoN2f6FEYsF0Nb1YdaY3xbsdl50ZTAPy
         aigceAGaL28SClzr6fvSAmCadiiX7wlk/FJIr6DH0UoV306uqcR+JnIDklwy/eHhd8qT
         VtXzNsMyfRpqIVeVzPQIt+s9O8CoGotk+pcS0NFCw9FO3AkUDQAZYc6Qx4xoLnUIsm7B
         LKOA==
X-Forwarded-Encrypted: i=1; AL+hErFGcF/kFY8KUCHbjFqST+2YVF/5C+bU8fnT2xVOcNNYpTbdLBA5jwKh3GYG2INBfsBgNaBvggEyPPY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH43O3F+IUUAShNkyopWFq+jSnY+1+uz2jJDam2gtt0c3Yf/1dZ
	U/Xy6jbTpkBVkmUKOosVaxPRI4iTX/pozLK1a4Gfw7ppysDo3nQ49fcu
X-Gm-Gg: AZFdTZdFVeavE7mNHbfdgug7+WnWSz8mZQkr8hT1Z0uzVrO1wJssxORC3qhMc8ZIX2r
	bj6IwDBB7NI4oSZ1nEnrqk3sBk6IV52eLoLsaNFrkZYeBJVmbrpG59WgSE27pDz/Sb1rys3ep2g
	rbX6oSTF2OfNxmpkfuO6U3f7FVjqXqYfsqyFwkuGWKXNRkNpve/19AsxrTTl1moBoaN2Lp1iSS5
	NCPz/YoEG+B+Q5D97D+aPnJYTZzMMHd7I8ymtjKFQULPnOQoG8gQNFBCmW/wfPcVEpdM2Q6z8pp
	Uv8b4gxcFcxquBKlmHz18iAL0Qkyk+i3yCZExiD+D5NcwUHuHDBjWZ5OXiitbgk0+cxY/NMmpv4
	JYQpkitL3d+WPhcN4xX8wfeehuVMwDkDYErvBI5jH9gx+6U0j0yK+prOM3CcANkAkWqcsB92uQe
	atAmobRegiy0z9qkz8cc2FpGQOonAtGfYjzNyEPhaKq4Bv1bZsMgjwz9hGqsOGPuxg7PbHKbNLX
	moEnXXyK/yZ7iK3VXKsNglGl9AXQB7KjrzOX6crecyjE9NTRxXZcXLrruysY7mDc/kipN1DZX/G
	E4HgoyyflBzQfHTwOJHAhhTxmW0ZnMeB4OQUEWJirqlAtvM=
X-Received: by 2002:a05:6000:2601:b0:4f1:440d:fb96 with SMTP id ffacd0b85a97d-4f1440dfc96mr37170993f8f.44.1798661419395;
        Wed, 30 Dec 2026 12:10:19 -0800 (PST)
Received: from bayram ([151.250.255.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0bcc1ee7bsm55476317f8f.8.2026.12.30.12.10.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 12:10:19 -0800 (PST)
From: =?UTF-8?q?Bayram=20G=C3=B6k?= <bayramgokdev@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rui Miguel Silva <rmfrfs@gmail.com>,
	linux-iio@vger.kernel.org
Subject: [PATCH 4/6] iio: accel: sca3300: Report the acceleration scale in m/s^2
Date: Wed, 30 Dec 2026 23:10:09 +0300
Message-ID: <20261230201012.1070-5-bayramgokdev@gmail.com>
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

The IIO ABI defines the unit of in_accel_*_raw after applying the scale
as m/s^2. The driver reports g instead, for both the SCA3300 and the
SCL3300, so a device at rest reads about 1 rather than 9.8.

Convert the scales, which follow from 2700, 1350 and 5400 LSB/g for the
SCA3300 and 6000, 3000 and 12000 LSB/g for the SCL3300, to m/s^2.

This changes the values user space reads from and writes to
in_accel_scale.

The problem was found, the fix written and the checks done with the
assistance of the AI coding assistant Claude Opus 5.6 (Anthropic, model
claude-opus-5-6), operating as Claude Code under developer supervision
and review. The values were checked against the data sheet. Build tested
only, no hardware was available.

Fixes: 9cc9806e2217 ("iio: accel: Add driver for Murata SCA3300 accelerometer")
Fixes: 24fb2d3c4620 ("iio: accel: sca3300: Add support for SCL3300")
Signed-off-by: Bayram Gök <bayramgokdev@gmail.com>
---
 drivers/iio/accel/sca3300.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/accel/sca3300.c b/drivers/iio/accel/sca3300.c
index 67582cc34..a8dc911e5 100644
--- a/drivers/iio/accel/sca3300.c
+++ b/drivers/iio/accel/sca3300.c
@@ -121,10 +121,11 @@ static const int sca3300_lp_freq_map[] = {0, 0, 0, 1};
 static const int scl3300_lp_freq[] = {40, 70, 10};
 static const int scl3300_lp_freq_map[] = {0, 1, 2};
 
-static const int sca3300_accel_scale[][2] = {{0, 370}, {0, 741}, {0, 185}};
+/* 1 / sensitivity in LSB/g, converted to m/s^2 */
+static const int sca3300_accel_scale[][2] = {{0, 3632}, {0, 7264}, {0, 1816}};
 static const int sca3300_accel_scale_map[] = {0, 1, 2, 2};
 
-static const int scl3300_accel_scale[][2] = {{0, 167}, {0, 333}, {0, 83}};
+static const int scl3300_accel_scale[][2] = {{0, 1634}, {0, 3269}, {0, 817}};
 static const int scl3300_accel_scale_map[] = {0, 1, 2};
 
 static const int scl3300_incli_scale[][2] = {{0, 5495}};
-- 
2.43.0


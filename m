Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260032;
	b=1uiT56IU7eildGisJD+P/Qekt1iskCGjsMYgCitcCIuXXM9hvsl5uxhVhTxUlOSLBleE
	 1fhPCD3ubZ1aC8PWvh6jli+cXgYManYBkJ1G/HI3UVK+TtmddnVb0MYsLErM8RpQ7mI+A
	 7+7iNnu6iPmqBgpq9ZOWF41YjwE4wL6j1kRbK/P/prIT5IjovHZZztq6Ia/ve+hadpGZV
	 kIZJCavbf+g2jPcxTwZZ1h90FeB8hgctk6GYBaZf1SpJEZ4FbhCJpBOEmwHK+rGrHv/qG
	 VbqWCuf6VFmIjp5DdzTCGPK/fR0jDiAxcafGWMjnq/+a+7+Nf0r8EOEVQ5kn6RHn2MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p0fY0ZyifsG9fPUdUDtIjlUlxMDU82nB1c8yPqrhQsE=;
	b=kf0ZPmbDj8XMTlyzN55bfSbf4jxjR1yaqOOMMtEoLaIchM2KH8pqh6sO9RrhYC0lDB3f
	 KBf8XYLhyM1H7Gqrlcwlw5OYr16l6tTR+q4zXZOKk1j4eImDqSzXu/qFRJ4s/yUMq0Jh4
	 C57coI6tGi+hUUahZAQhHLTOZ4Q3DI321x6J6vgNsyin4iyTh54E4ACAxwZWWF5a8NIyd
	 Qmg5DUG+mBFuUdWBWvY+aMW2b086gTysdDCdLlhFmz32X88VtyfM53ZczhJRw755240BD
	 lWBxZPaAnWHx/ebhPlbgcBBSV7ti1u7MSifqH0YjSxvqHD5dU8/2FLE+LPZhFoR4ezg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tUDLKaXi;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 504A6606A697
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 14:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 504A6606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tUDLKaXi
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f020d0169eso17618875ad.0
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 06:53:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797260032; x=1797864832; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0fY0ZyifsG9fPUdUDtIjlUlxMDU82nB1c8yPqrhQsE=;
        b=tUDLKaXi1956GFOntwFB+DNRaF2JczArsuQCj65Ic4+YILSZ4aqn3ct4QsdeNL77oo
         pred0gIoXEqiLYkuySyeawSnDDuoAj7/gnR+6+7JoIkG2DJ4SqNq4QGtPkqneKw6l9Fy
         pdjFlnq9lVnRP56pCz91wvDVNOMmgRT141O3aG0HTA27iOAVlUgRhBKu/9CoXHUVaHxM
         ddxaykHYpMECntSLQapKQgA3iNIpmKlr4ZjCvpbo2cl4jVdT66eNOeotuOs8yq+p5Cwm
         fkNVkw3fVTyQFgUP1EFToglKD6Ow8enDARnzWFfEg6/HrWGr7+teNdpw018xJwbCBgRw
         tRzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260032; x=1797864832;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p0fY0ZyifsG9fPUdUDtIjlUlxMDU82nB1c8yPqrhQsE=;
        b=GfDC32NLsOtUK8UEmIjzvxtHqEu4sshB3yy0B0WMTIIgd7AazvISgIKSNy2/80Iffl
         kr9Q02YyiXrEKEiv6BLSFdoNrEOEJl26uoyXiTdtcU7j+qZpkQm2bj934mhL/Qn6CP8H
         lXPZkvNU9IsGMrSnMWiMJIMeWgV4S30WC4QjU1a+n+xZ1oZSk1xD6X2MRS4yFA/J6ZcY
         aQnEbzv2nN6cCHZ7t4V5fGUqPVq8GjihhpWJA3Yw9VGoxmFhA8dikq6shK7Jc9U6UeFE
         Mp6Vmm9IYQGQmVPv/kR55mEHgVAYqDXmdaLI2P1/x1294AMNOm4hnzheVmirn/lpcFuo
         w0bA==
X-Forwarded-Encrypted: i=1; AL+hErEmYqfJ4H0yKb7VSl7u6JrlpR/bDVnJDvgVh1ILd4Zg918ya7ItBT8Uvqb3wu4itTvfoEkO8YZ/QaQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGC5QcEiW9LJavDa1uWItx0UO0JVVckrCqy97f+gIGcB02sbkxr
	uzGXoOYzNkdotVKFpVlR8Gr8VYL9d4uyC+5oYQ7UhNuUmZYUuMIatbkv
X-Gm-Gg: AZFdTZep0uYmnTLioX4KTkjQkEBxKj/5+iW8eEEP/JyvPjFkDSgX9ve0QhqW+gQsCuP
	DQjyf15BCkVlfr8Pyw6bLJ1t+b3JIm2smAxkqUWS2mjCpCaxJ93yKP+tHdJaXeDYcSzzwvCglj5
	/r1EftltBNGYZA9sENpezH/q3lCVVBEiRHxbz0Mwr2p4wmys9MtF8fxjoqa9OeNBAFQqevRBeZI
	MAKydoC8rldCfMXH3ZiYKXbdGQ+Fw3ugXqF782w1eAZ3I+EK8JmYT2OyTqaftMHzMuXbSHFAV/I
	A7IbeG630urCs7OkmISPW2k5u7NpwUIXursndYqaCqrs3UnNEpVUYGbAgcLb0B7DUKN6CGHzEbU
	JCP2RPdp/0B73gjfSXiwyzmW325ZYotv5lwPBJ1PSEy7WIzxKlaV/eMHKRm96uhWT8jjKGL3AN/
	zBN435xABWmZTPcCde2uQ+chX4mg9FJOQ+aC/gwK2YDPGl0p2uSgIhlfbNzcbO2UdN0XTnUCgaV
	EALXk/nuYQXN9QdDI/02PqwyttGjn7xs3MAopEEPDah9DWd0MRxKFcxCIIRKbALJ0s03fyzreEe
	BMiTUdBDPfS/0OsZzE9eaDnuJNhRMhUTm/RHvoQw9X40aP86PtWCg2PPFZQFiCbGPQQv79AwozA
	IpCy5k5CX2Zyj9QYyuDiLu5u15Dx3dr2wYIgRbw==
X-Received: by 2002:a17:902:ce8b:b0:2f1:70a4:7ce with SMTP id d9443c01a7336-2f4a93e15e4mr53117435ad.48.1797260031659;
        Mon, 14 Dec 2026 06:53:51 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:b6e3:8617:d4dc:874d:91e2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71e28sm47389805ad.53.2026.12.14.06.53.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:53:51 -0800 (PST)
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
Subject: [PATCH v4 8/8] staging: iio: impedance-analyzer: ad5933: use masks for settling cycles
Date: Mon, 14 Dec 2026 20:22:56 +0530
Message-ID: <20261214145256.196744-9-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214145256.196744-1-punnaysharma805@gmail.com>
References: <20261214145256.196744-1-punnaysharma805@gmail.com>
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

ad5933_store() builds the settling cycles register value in three
branches, with a shift by 9 and plain numbers like 511 and 1023.

Add masks for the two fields and AD5933_SETTLING_CYCLES_MAX for 511,
with the register layout from the datasheet in a comment above them.
Pick the multiplier with one fls() call instead of the three branches,
and build the value with FIELD_PREP(). No functional change.

Suggested-by: Andy Shevchenko <andy@kernel.org>
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    v4: Andy asked for one calculation instead of the three if/else
    branches. fls() now picks the multiplier (x1, x2 or x4), and the same
    two FIELD_PREP() calls build the register value for all three. 511 is
    a define now, AD5933_SETTLING_CYCLES_MAX, so the max_cycles local and
    the x2/x4 defines are gone. The comment above the masks says the
    multiplier field holds the multiplier minus one. The 1023 change is
    now patch 7.
    
    In a virtme-ng VM with i2c-stub, I wrote every value from 0 to 65535
    to settling_cycles and freq_points. The return codes, readback and
    registers are the same before and after.
    
    gcc and clang only change ad5933_store() (objdump -dr of ad5933.o).

 .../staging/iio/impedance-analyzer/ad5933.c   | 32 ++++++++++++-------
 1 file changed, 20 insertions(+), 12 deletions(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index cfd5be67d284..fa7afb66c1a9 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -5,6 +5,8 @@
  * Copyright 2011 Analog Devices Inc.
  */
 
+#include <linux/bitfield.h>
+#include <linux/bitops.h>
 #include <linux/bits.h>
 #include <linux/cleanup.h>
 #include <linux/clk.h>
@@ -60,6 +62,16 @@
 #define AD5933_CTRL_INT_SYSCLK		(0x0 << 3)
 #define AD5933_CTRL_EXT_SYSCLK		(0x1 << 3)
 
+/*
+ * AD5933_REG_SETTLING_CYCLES Bits
+ * D15 to D11: don't care
+ * D10 to D9:  multiplier minus one: 00 x1 (default), 01 x2, 10 reserved, 11 x4
+ * D8 to D0:   number of settling time cycles
+ */
+#define AD5933_SETTLING_CYCLES_MSK	GENMASK(8, 0)
+#define AD5933_SETTLING_MUL_MSK		GENMASK(10, 9)
+#define AD5933_SETTLING_CYCLES_MAX	511
+
 /* AD5933_REG_STATUS Bits */
 #define AD5933_STAT_TEMP_VALID		(0x1 << 0)
 #define AD5933_STAT_DATA_VALID		(0x1 << 1)
@@ -398,6 +410,7 @@ static ssize_t ad5933_store(struct device *dev,
 	struct ad5933_state *st = iio_priv(indio_dev);
 	struct iio_dev_attr *this_attr = to_iio_dev_attr(attr);
 	unsigned char ctrl_hb;
+	unsigned int shift;
 	u16 val, cycles;
 	int i, ret;
 	__be16 dat;
@@ -447,18 +460,13 @@ static ssize_t ad5933_store(struct device *dev,
 		st->ctrl_hb = ctrl_hb;
 		break;
 	case AD5933_OUT_SETTLING_CYCLES:
-		val = clamp(val, 0, 0x7FC);
-
-		/* 2x, 4x handling, see datasheet */
-		if (val > 1023) {
-			cycles = round_down(val, 4);
-			val = (val >> 2) | (3 << 9);
-		} else if (val > 511) {
-			cycles = round_down(val, 2);
-			val = (val >> 1) | BIT(9);
-		} else {
-			cycles = val;
-		}
+		val = clamp(val, 0, AD5933_SETTLING_CYCLES_MAX * 4);
+
+		/* Use the smallest multiplier that fits the count field */
+		shift = fls(val / (AD5933_SETTLING_CYCLES_MAX + 1));
+		cycles = round_down(val, BIT(shift));
+		val = FIELD_PREP(AD5933_SETTLING_MUL_MSK, BIT(shift) - 1) |
+		      FIELD_PREP(AD5933_SETTLING_CYCLES_MSK, val >> shift);
 
 		dat = cpu_to_be16(val);
 		ret = ad5933_i2c_write(st->client,
-- 
2.56.1


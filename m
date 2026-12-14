Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260023;
	b=R22bwQ53rtNQzNHtDmKh1vWM1O07VuVjtdTdAv3eT6YBhYDv+hreMuc+Y3XldauC3xD+
	 YNnjL8ZrbxOtnXxYQ8DCVyHNEectyrTKlmcg+Lnf6gq0Etp+KNv5A00TTmLyIrNicgHsb
	 WzUZOiy5tUUAXvdobJcxlanoUYCSjbE4mIXUYGLN9luRcN6mlp1pQYJ5CXaCjEa0g6SOY
	 EsyVqg6wPUuiuLxS+Ijnn9M9Zw8MaQxp6T9vigjNNx/beSrE3whwePEvb1pwIES8VkhwL
	 BLkhGVhlnQd/0q98WTiStiXiOWHUNrn3o6jA+mmCx/ykLUKzRltgiIMIgCgFA989bdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v8I8XnA/ZkMPuBR9//sD+H7UGYVYgWz7iLyDBW2hH+U=;
	b=S6T6d3E0a2okuwZVRqNNo4AMrxUWH+5ITi7jM1k6Pqi+TLwxFCjwoO9e2nWc2Gxb9L6p
	 53Cb33tJUoxeb/tdXoZamUBdxzM5p0imytosdwWbin5+a8KcjiZSZ6ip/4wAy5M8gWOXL
	 nAdZoCrE0Hlk7om33N2aHxpR7X1hRo58k3+3FEkw3pQqrZOOgOOOc3zrES9i1ZU22zsF+
	 QZLatUL5zeyGHlwOZEzL5nOWXLQPyBmEcHA3LbDvjKZBBKv2maWtWQSUCBqZzqMFwuByb
	 H6odd52RyWc8N3QnJAdR6G9iS2JHrEEFQgft7l5F+OO8j3+xgML8iPPsGKTvhMrp6GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="b5H/QaHT";
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B35CB606A685
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 14:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B35CB606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b5H/QaHT
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2efe591a1f6so12694365ad.2
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 06:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797260022; x=1797864822; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v8I8XnA/ZkMPuBR9//sD+H7UGYVYgWz7iLyDBW2hH+U=;
        b=b5H/QaHT2eLLBz3a5M0hZ+dwDVKlQ02olfI2YjvZCsHqPS9LEaunq9N9cN1EKRnHii
         1B89iMsIXH1yVG+kkbup5fREiH2DIlMFXIyY/EQ4mzHnEdyAT8zaYvFQE7kGaehE/kBc
         XRuptB9EOi0MYVdTO23eITfkbDizmMYpVKJwmxrqPVRsViLmPq3QMBG0JzRY2ycqL5xf
         cEIdu0w0ZKJC9VRiJ72XYTQ+8gp/6Lk2aRm/rx63w3svAWQz+TNu8tYEwbaINvJuMJkq
         aFayu6ixZIpNnjux/jwI0VedJBw22+u+CUG6kEU7wqdsnu0OlEUXuvGNYA9Jz+tlT1Hj
         wPRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260022; x=1797864822;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v8I8XnA/ZkMPuBR9//sD+H7UGYVYgWz7iLyDBW2hH+U=;
        b=oHkSTaI8fDZk9WyDWdT2SQAdd1vp6wRfrxX2IJbcrFO3wOO78orNpQXbfqzOPCdLcl
         KUbcNnx9Bo98X8NhbzBnnjfrK9LCWWdc/j/1eNgZLLSvyy4K8CmzGo+enHjU7Ju7dkPe
         YVze7CiI+sGJHC6Up4FnPje7wYlQ2a9fAACyYPXm3hczkuuizBlH6UZ6EKjXMhV6o0Jx
         FVIRUbCiR413pkAgFLgXgpt5d7+3TTSz2jRWKT2fERS+mDbCfX6V9t/tmTFczNjFTIJE
         fwM2jb/QXqI2VAm/O6r/5TLL7V2qodYRjkA+AnAk/kuqWw8Xsm0Hin0EfIYfpvbgwDdX
         coVg==
X-Forwarded-Encrypted: i=1; AL+hErFoOOkLrSQqRt+7FQ9XHnxYMo3LSfGB6SMdGxacVc2yO8UoOTpTE2iHP0I2toMiliYcYLygYi3UXIY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGh+thBfgH83mz+nJ6TBgoCf5n9Z73eHT0qGpDIlBHRvAV4ZjDI
	CIBP9xYgvVMYp2kIQOTeIny53gGEQS+ErgazTls/Eq7AmZKx9JgCm33H
X-Gm-Gg: AZFdTZdBlWc2VR7/pViomyq7SD8YqN3uqN3YKRKaAmOmGjp+2UtrmEM5R6/dDaJ2avQ
	u56dhGM3a4SRlvjnCA0sDhICzD4RzT86VNOsJjSkThI5q5WoHiGQ1ItRd9NwSKvAHdk1rADMXir
	rru21Kut/zc+oUe22fcNDEC9g/+AttVfGyFF3xCXU2L3RVnH1TZjQHufz73TTAaI2WVP+36MgRn
	N8omsc8v57tD9rNo6Q9BfWhskDWnSLyqOB87YvbL3QFbLGlsNlY3DU9J2mmmb6kLWO1FJwKCtcW
	H7NF4P41rBFzCtrGINtK8opxo+BGhyk98fvAE3QWmAy6HsHnwVA7m/27M0EHLEg6H8hqTRfWhGf
	vRg4VkB3CM6NY0Pe0qlr4mX04X2wRWjB+wsqQZbTWgmSqGnN0783RhaWB4fmGszBw7Gsh1/q9/4
	WBv9qIkMCDC8pmRX1htahh+gFBr51Do6eHfCTEY2RygtLzjwbt1QxChTnlVVwYk/rrLH5jxUskL
	thIsoaeF7BRyJoC8bjX5lHTb5jONJLhX7LlhcXymTVYvZGhgcCYm7x8ghEiLLwRPRGi9jFPT/Os
	RNuhIYrg90nXvTmiOgYSlNEhs2dvBZd4AR0xekraFaavDn/S6DWeZGEK0jqvv+511Z16JuGWiy4
	ArUnJ3+ZRApdgDtGV
X-Received: by 2002:a17:903:320b:b0:2e9:3dd2:a90c with SMTP id d9443c01a7336-2f4a9296ccfmr46608425ad.20.1797260021953;
        Mon, 14 Dec 2026 06:53:41 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:b6e3:8617:d4dc:874d:91e2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71e28sm47389805ad.53.2026.12.14.06.53.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:53:41 -0800 (PST)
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
Subject: [PATCH v4 6/8] staging: iio: impedance-analyzer: ad5933: clean up frequency handling
Date: Mon, 14 Dec 2026 20:22:54 +0530
Message-ID: <20261214145256.196744-7-punnaysharma805@gmail.com>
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

ad5933_set_freq() takes the frequency as unsigned long, but it is at
most 100 kHz and gets stored in an unsigned int. ad5933_show_frequency()
still uses BIT(27) and 0xFFFFFF, and casts both sides of a multiply to
u64 although freqreg already is u64.

Take an unsigned int in ad5933_set_freq(), like the helpers, use the
frequency defines in ad5933_show_frequency() and drop the casts. No
functional change.

Suggested-by: Andy Shevchenko <andy@kernel.org>
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    v4: new (Andy).
    
    No functional change. With clang, and with gcc for i386, ad5933.o is
    byte for byte the same before and after. gcc for x86_64 builds the
    same code (objdump -dr) and only puts the functions in a different
    order. In a virtme-ng VM with i2c-stub, I wrote every value from 0 to
    100001 to frequency_start and frequency_increment, with the internal
    clock and with an MCLK of 500, 320 and 6.4 kHz. The return codes,
    readback and registers are the same before and after.

 drivers/staging/iio/impedance-analyzer/ad5933.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index 775a3628c965..844030cfd955 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -214,7 +214,7 @@ static unsigned int ad5933_fit_freq(struct ad5933_state *st, unsigned int freq)
 }
 
 static int ad5933_set_freq(struct ad5933_state *st,
-			   unsigned int reg, unsigned long freq)
+			   unsigned int reg, unsigned int freq)
 {
 	unsigned long long freqreg;
 	union {
@@ -307,10 +307,10 @@ static ssize_t ad5933_show_frequency(struct device *dev,
 	if (ret < 0)
 		return ret;
 
-	freqreg = be32_to_cpu(dat.d32) & 0xFFFFFF;
+	freqreg = be32_to_cpu(dat.d32) & GENMASK(AD5933_FREQ_REG_BITS - 1, 0);
 
-	freqreg = (u64)freqreg * (u64)(st->mclk_hz / 4);
-	do_div(freqreg, BIT(27));
+	freqreg *= st->mclk_hz / 4;
+	do_div(freqreg, BIT(AD5933_FREQ_BITS));
 
 	return sysfs_emit(buf, "%llu\n", freqreg);
 }
-- 
2.56.1


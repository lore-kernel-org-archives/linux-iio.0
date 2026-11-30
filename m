Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056246;
	b=F8+ti4zpjbUmYgGc/n8E+P5FxPSfDsNJcBRkvYrAdWyGjYbfhJiu2fc4yA4iAkcfQPZK
	 yfUJ8p8bJ3RGCeQXNCBqwRkYo3IFk1ibANale2f1mzpkvEOPGeuvmMRIr0mmCbRNFW8dH
	 gMibd6s+ap6Pb/DprlyAWYjS+Dcy9QYi0eeS5xABH9EubPIxJdfrLM4pIYjCVWj0xb/1c
	 6UdkKHS4s8e8AevCzPfsDhFrChs4BUOU1nOuIJFRN92U1QArEw5cYqpbMqVsKgsD61/Qf
	 WIEK2Y3lMLPcweoN6QvhAc84ZdqfK6KxhKH0Bjlt6ImhcjLNxaAxagHuJqSpVXdX3Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=EyFKKviFKEdPA1/mTIAZMpdo9jg03KTsm1zg5y/5lIo=;
	b=2/sAPhjgsY3uD/vTq+qTPdwIphJ3U+SVi1eaJ9CvV8SfH/UtyfI1ARsqJIVwm9vhY6nN
	 L9RgVC0Oannx/53L4+/h5c8QD3dKsOdDg8qBM4jDFbFTugp3VceZBWWSCyiGZHY7j2m+R
	 4bk5uKxMgx9ZJCbLyTSAvyY8xcN9EZ+XsKJiCEpHudmQ/mfqrzKxf/zPa/XMcYDJETbyg
	 +5aGcjozu9e+zSWIbOL+B357/1RpDYNJEqRqRfoTA96CGtyLhJwGwmYpCleUh6cuISjs4
	 gt9JlMIr6khDPZCv1hbgytjOKZHkVR9cDinTyK8vhrUgNJmRv7mvh8IOApXaNA+vUsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ka1A3NvP;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E541F606A686
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 16:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E541F606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ka1A3NvP
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so136602295e9.1
        for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 08:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796056244; x=1796661044; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EyFKKviFKEdPA1/mTIAZMpdo9jg03KTsm1zg5y/5lIo=;
        b=ka1A3NvPST4eMUp0X2/pLxEiD0KBaB7u27DMPMig+0fn0eiqyBds6x3SH+LWKgHe/z
         /YrBeCTAjfArAeANFzA06WNMfIfA/CTjdKo0OTEtBpHB+3LDxeXh+3sNJb8b1r+Kclwh
         ZtViFCr0ojgwPBYG1KjnrC8vYk4mnBgvOytDMS0zIGkoS9NrWVrZfHQi+ai3vXL7hN5E
         lUSFmeJumesQzTMCiW1QEPxvhC6Q2VWiSHKXnWspMQl9lpKDPxISreDU29RlPICXsn8O
         oFBpzWH8qbu7kJfGI4zYtlaAoYNLjSSZ2RJ77BD8d13Zra7s2qsYDMrh7KuS+2X2TxTz
         HY7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056244; x=1796661044;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EyFKKviFKEdPA1/mTIAZMpdo9jg03KTsm1zg5y/5lIo=;
        b=YRijqe2bNTHajoTjMuvdv/qFSZfxpS9xH6lNdpkeAXg7mslKMfVOMhisHl/UllwJk3
         6Gr0DIcaA4GfZJ6cgxsGUuo00+gqyCWIzh50t/SQCPrjIJdY10r8l3M936oShTPU5tyT
         0U4IHxJivGYZ5frxXn4dl8ETjtc1nvGsPUW0tLmZLkEcx8K2AEYPbMObTcKmZfGG+EHr
         s4PGt7dDsd7rXfFox4qeHS9emmdJ3ZwW2KkkSM0I7ecqmoCHD2sqInIXG2Yv9HRQg69x
         1j9GKmEpE5Bt5XXxnTm9coYR9blvLTPs5t+5IngRVMZw00cESRFK5SZC+E5ndEQdGvlF
         9Y/g==
X-Forwarded-Encrypted: i=1; AL+hErFLJfbAFuFzT83mt1pSyf+RAALoLOuHAAUo7VSRRfH6GmwzCelcjNvcfz9aFqcahfceTHnERArndYI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ELnFbwEu2AlhzzdnzDpqe+bJSxoxY7p3e0CzlK9vErUQ3wBNz
	4YMyYKu41ceAbpmNee44pL2uKac4Bxdl4oJIKde5RLJaba0LJnW8qMOFjCL0CL47WiU=
X-Gm-Gg: AZFdTZdLi8z5f69u0QBBmIFeXl61h9L9qJyMyTp7Vl0QfitNOsGn84u+OsX+2E1VEx4
	vgIk4YofTGNa4046j725tmJF6+DyU5rPQAFVT9IPDuoW+sF0UjW4w3ObwL9o6bvfuR/V7Jahr+W
	C1OlQFKw/Zz4j2tOGW0hFhmG4bKy5vLbgTGT9BtoxNNcnlHtF/wEpiDnpaZf4DojJlWzoE3Vcro
	WACiTKoLZ0ALpH3FOcltm8NSMdlKJ2nyt2HVN2zfozs4xt5tbNl6gX/QCMRG9/PIqtXEvH+Qqrm
	qBjGKYFhjDSuR9MzIdOTS6nv62Puz2DLbMtzuS9jbZ4ehivFoFb86eoczkpew//3sXzahmAyGr/
	37tYnv221Dv02HbP0/xFCT+XfWuy3rgL97sz4UQ1mcuJRNQlkZ4jfiuhBLfayXJf2jylVcbloOp
	xjFsW3tUKMKATgPQRbHE9kr3jd1lju1pSf5hcWiv8SD62s5mcOvmMg0NpFFG8norjvGA2QlTt1y
	Hs403zfslNh4VqeL32ZSkDPCXOjmAlxpKAmZOAiwHfn6pSAlg5fRTXZARo7uZsKl2mJM9/ISWit
	1O4OktFNnRF/WAKXQmcHYiNMXNmDw7kxjLUS+RCxCDL2hycGnvA=
X-Received: by 2002:a05:600c:c086:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bbab2c6d69mr229206385e9.8.1796056244077;
        Mon, 30 Nov 2026 08:30:44 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884c3063sm900147645e9.15.2026.11.30.08.30.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:30:43 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Mon, 30 Nov 2026 17:30:36 +0100
Subject: [PATCH v8 2/5] unaligned: introduce be56 unaligned accessors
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
Message-Id: <20261130-topic-sm8x50-iio-max34417-adc-v8-2-6efef2782816@linaro.org>
References: <20261130-topic-sm8x50-iio-max34417-adc-v8-0-6efef2782816@linaro.org>
In-Reply-To: <20261130-topic-sm8x50-iio-max34417-adc-v8-0-6efef2782816@linaro.org>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, linux-iio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux@analog.com, 
 linux-doc@vger.kernel.org, Marius Cristea <marius.cristea@microchip.com>, 
 Andy Shevchenko <andriy.shevchenko@intel.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1503;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=VWjXeVXU6bySoahX+1zByOy26x+PcpghUtYIOiReO0U=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrDaSuVl75N6tT03S7nqsWCRUY7N1DoGS04XalZLc5
 RKF1R/WJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaw2krgAKCRB33NvayMhJ0dPtEA
 DIf8dR6ur/q6H3/IRQeWLo4XqBsdHYo6GI/NjHdiLQ7JSUX/zQGFCPKy8oVOeIR4wRpiFA+1jsrifG
 uY9uu3ftD0rXBAEAyL9EZukhKieXbIwLEXC+yhsfoLfwdvOOapPcc3hmvbXlGB/a6JO06jF8ywURjD
 OWe+BKOmO5CgBXFHbgsoYQcuxXmiGVQ+cKeYNwzWamBEQgP+ni1D5VWHetXN6t6TQ4/o9LtOZ1bW6I
 spN7lnQWp4on5My1E0uLIJeI18zqz7wZ/enknPcUTT5mQ3LFl55nrUKiPvXqwSNCHvF6xLzJ8QfQ2k
 OrkdUMo/GyupUiIkO3oGWYiZ7fIstw7FWyBzbwK0d9fkvQyNQ9oq+239ljh/4Xa9TCNxLB4HBAkQx5
 xdF8wFB6lN/rj0ZQfsA5Ke7oTpQNkCyA6PCOcWlbo4KVaVDr4EzP3Xo06gNbl9XOyEtOKJI+3NFup+
 /YlZC4Gl+l1ZCnJs5ig2zRlxOC/mpfOhnFLvR/35h77mB0k/wvKKJaIrRLZbfa3Sap19LaPdQenlXX
 SAGTsXMCBDr5kiEd2ik5ZMAi5cTQGvL//tHNaE5lfOazEM5uGT1/IOeREMokHtAM8xXWZ6MXgOsjOF
 pkRFboGGP97ShaiOk9CjPBCVb9BywXoVigcPLmjNI34w4Nre/2mGAbgfMNJA==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

From: Marius Cristea <marius.cristea@microchip.com>

The MAX34417, IIO driver, is using some unaligned 56-bit registers.
Provide some helper accessors in preparation for the new driver.

Signed-off-by: Marius Cristea <marius.cristea@microchip.com>
[narmstrong: update commit message and move to include/linux/unaligned.h]
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 include/linux/unaligned.h | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/include/linux/unaligned.h b/include/linux/unaligned.h
index 18c4b0c00e2a..d7937088b2af 100644
--- a/include/linux/unaligned.h
+++ b/include/linux/unaligned.h
@@ -142,4 +142,31 @@ static inline u64 get_unaligned_be48(const void *p)
 	return __get_unaligned_be48(p);
 }
 
+static inline void __put_unaligned_be56(const u64 val, u8 *p)
+{
+	*p++ = (val >> 48) & 0xff;
+	*p++ = (val >> 40) & 0xff;
+	*p++ = (val >> 32) & 0xff;
+	*p++ = (val >> 24) & 0xff;
+	*p++ = (val >> 16) & 0xff;
+	*p++ = (val >> 8) & 0xff;
+	*p++ = val & 0xff;
+}
+
+static inline void put_unaligned_be56(const u64 val, void *p)
+{
+	__put_unaligned_be56(val, p);
+}
+
+static inline u64 __get_unaligned_be56(const u8 *p)
+{
+	return (u64)p[0] << 48 | (u64)p[1] << 40 | (u64)p[2] << 32 |
+		(u64)p[3] << 24 | p[4] << 16 | p[5] << 8 | p[6];
+}
+
+static inline u64 get_unaligned_be56(const void *p)
+{
+	return __get_unaligned_be56(p);
+}
+
 #endif /* __LINUX_UNALIGNED_H */

-- 
2.34.1


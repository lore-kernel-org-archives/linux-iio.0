Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796573255;
	b=yY+2XF7EhoaL/usKAcoZ1sUj/AvxnZY37N1/6V7tN9bwLmGSBscYISFhP8x5CefvOL7L
	 TCCwUDNA/iimOwhaYv7JhlJq354Aaz6c0/p7D6LaaUnYErZq1bVdJKkx+qXle0kJgE7Fd
	 0h/WJvu0G03fBx+ce8sOHAd7SOzAm2vFQl8ckQiSDnlTC2QMvJEmDViEBlmLk8mCWxWT6
	 quq4Jp47tdMurq7JfxptmMNGmfcNtiE+BGwJCZXxQzmMnFxPtga2+2PkE4Tw4ytmWHIzU
	 ZMsMMi2ukB0bmV+2Rj6nE1SZac0eOd0/sIh3Hh/Pb0w45+4WrSCd1qZVAUMcOf4yMjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SErsDr7R1+nwJaJZBGTL9FA9NF/cL2Lva3G7Uz9ygCY=;
	b=LqtCxDB4ysdWI9p3Aap5oJ+sSSBgqDnFx4drq5HgYrOEeUCuefp5a0ZqBh/5K+NJvUhK
	 a7DdNhFENMPOQvGCXlv67GpAii/GtrC9Uevce+R+bSc9xaqSChtl0h42bTYpf127Ao/Eu
	 b5Os9eMmpfkAUenV6TFRCZwG0RQ1tf164Z4VHmfw3EUaGc2jBOirVInnC+rw7HHK+NBDW
	 LUngfZfKmMs+7f+rcLkKays5RaAV2V2vvo51xHXXT/vFnue5dYLLwfrQWz9opaEtIge50
	 AMBwIChejPewZvfhQw+Im8R9RpR0H4+5BftCEYjooFrdBc5s1sAUfMVEZa6RNxbVBZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tf41A8IN;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A072606A322
	for <linux-iio@vger.kernel.org>; Sun,  6 Dec 2026 16:07:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A072606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tf41A8IN
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b546061d58so5817473c88.1
        for <linux-iio@vger.kernel.org>; Sun, 06 Dec 2026 08:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796573254; x=1797178054; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SErsDr7R1+nwJaJZBGTL9FA9NF/cL2Lva3G7Uz9ygCY=;
        b=tf41A8IN0m3aWjzFC63AgM0j7eMFHhlcKGi6lnfl9xewU4pqABiqc+Ia7EaKEHcZMG
         z4ewc+gGVy3fautjy0IRaJpxlEJ1qWf5JzPDzP7XS5r/XgyxtP05633F8xmJJsXYRMK5
         edy1a+zMA1rlVT5WQ124GtIL0dK8PXTTa3uPN9lzYj8PETq+FrQkrun4N8R5Z841bd+t
         WG1cN2CjAsY/xWNUT1bp39evKYeI+Fhub3IVCxpUSlUhBW7JoEIjnvmDsDOxDofA/Bqa
         okgLNV2906c/dkMDK5OSuCxOlfg8J/OoPqIRWBZ020VomSid45fTxzh0a9Z8jO6xHFFP
         NoAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796573254; x=1797178054;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SErsDr7R1+nwJaJZBGTL9FA9NF/cL2Lva3G7Uz9ygCY=;
        b=MTJavfuc9hleZyCmP3w4AsCmQQsrxRGD8LQDo0B/Hmxodn2/yxfWtRk5au4hncv1t0
         zykyObr7h3lqs552OuaZ953+ZHBECp9sJFH0IyfFv/Q3FXCFpYKGFyTUAjBsIlHHznZ0
         rYW/xHP0hg4sdB4lT04DHG5+DbT6ZB9R2TBKrwYVXCjOb2cAaSZOMgrNhwSfFjE1wSf6
         0ET478l5N0Aj8Vx1i8xeafAdJfXz05HSV66F98enPO/k/G+D+rtuv2jlytMG/iUxpT6g
         RGb0+lU3RYCSJEhqi8IkRuXTt7z8Fmv91QMXf61a/jWDQNZIKmRbCy0sviAqxvd9V05T
         e5wg==
X-Forwarded-Encrypted: i=1; AL+hErEEgQQfEClLWluE+ytNmKSxVFiwZAxWrTYLslpGAYkDR9lCqzMUX0MVLt7VQ+JE5xG8SUGcnp1pGrM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hT9oRW1lJG55wbP8jeOr5Cp7YBk3eWWQWwcF7z3wUiorjBDV+
	JTvWU4+gJOX8wdN1vPpmIPCRDT3YjmZNH9kVrLh/ITqh6UMgA4KZnkhoECNgfHCixJc47w==
X-Gm-Gg: AZFdTZdcb+BeBjs6c+zqQ69pS8/gRpjbimUZ3eWLlNLN60388asCpbIH8QryYEb0WpL
	yE80DEfWlvF6V6HBVHEfA78eZoPYAb8qOdjGhE6RqR0FLD2NyItumOucXLA0fyCtqAjUB6OKLy2
	yTPyjoM0hFLnkAQSipO1m0NcSxTyyjVhxA6Srbb2VITWYRccU99jK8JkeJToSRIEKAdue+eAlok
	WNuvD48LUyYSwfWysN1NDHTZrUCAryQ7EJ5e2RMqSjju3CV1qOi3SrQ26iCP906m9ZwAjA10G9a
	w7BEgxiycCJT9Ah7E3Xh/bKHMADDZr67B3SrOd1fKxyXEw8xRtKTkuHcaW/Ix7pqP2g36l2IYTH
	3lxMKHM6mHRkTStCyRRC24VSID/a1o7APX646LFvWR890bEelyzGm9VjoZGuHz1IN3KenAomLWg
	nldN5rVr5JvPoFbgETeQLlybHckeaw6fJdCjSZzCO9Iu2vezbVZjb0IAr1b7bDkF1/jk4lnfoF6
	d7iB9tDrTB66ngep5j4NI7J2N41gLzPAxKdH4L51+HPnCMwLp1S55EWoV2LWWShhW+9qnykDDDC
	VBMmbtxP4bs+2OelovCnUZ4+7+W1G1cIXpki62AHY7r4CCwfNLo9WL/5EAvfSOtZcrqSTqOwA8G
	Jlcn9yPfoq2QZxEiro2THvdS+fmdEIkblPAymPzT2iqx68Nu5zd0AL4gQnz1jBDYLiSHTFKIDK9
	Z9wjcNQVNLws+h+sy1yr/5/PaW3hNPYv1Iqy2dZy2DJvE=
X-Received: by 2002:a05:7022:282:10b0:16d:1e24:5cc3 with SMTP id a92af1059eb24-1b5d70f1982mr7677526c88.19.1796573253066;
        Sun, 06 Dec 2026 08:07:33 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644109esm30491798c88.8.2026.12.06.08.07.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:07:32 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Gwendal Grignou <gwendal@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/3] iio: proximity: sx9324: reject fractional event values
Date: Sun,  6 Dec 2026 21:37:17 +0530
Message-ID: <20261206160718.219937-3-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206160718.219937-1-kapoorarnav43@gmail.com>
References: <20261206160718.219937-1-kapoorarnav43@gmail.com>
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

sx9324_write_event_val() ignores val2. The threshold, period and hysteresis
are all integers and are read back as IIO_VAL_INT, but the core parses
writes as IIO_VAL_INT_PLUS_MICRO, so a write like 1.5 is silently stored
as 1 and -0.999999 is taken as 0.

Return -ERANGE when val2 is not zero.

Suggested-by: Jonathan Cameron <jic23@kernel.org>
Fixes: 4c18a890dff8 ("iio:proximity:sx9324: Add SX9324 support")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/sx9324.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/proximity/sx9324.c b/drivers/iio/proximity/sx9324.c
index 762c327063f9..d1de7902597a 100644
--- a/drivers/iio/proximity/sx9324.c
+++ b/drivers/iio/proximity/sx9324.c
@@ -712,6 +712,10 @@ static int sx9324_write_event_val(struct iio_dev *indio_dev,
 	if (chan->type != IIO_PROXIMITY)
 		return -EINVAL;
 
+	/* All event values are integers */
+	if (val2 != 0)
+		return -ERANGE;
+
 	switch (info) {
 	case IIO_EV_INFO_VALUE:
 		return sx9324_write_thresh(data, chan, val);
-- 
2.53.0


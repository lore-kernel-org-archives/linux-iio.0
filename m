Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093105;
	b=hff2QEn1xaXe/kNJrQRSFLrmrYs15EVA24X/TwhqKkDePcoWTZb/m+tM89k8YApPHopz
	 ve+JBHJoCMsoTx67mtVzpnVEDgOndz2Ad7tFZTELgk7ENOSLbExRPB72OTa++0WwbOGc/
	 RF5Z+aS6fU1lxws2VltTfN/blpyXIIxoxePFvrWEwATFHfIlXfL6OuNF/Iv0ZZN3FTend
	 64ED3iar2ouQTXtvybrPpZotj8F2Af+jUQO4ONajVJTQh9bkpxDzpBm8mive6ef7yw4Gw
	 MCIzn7lpP+oIuK/nHJetQ8/zWzSGIZB8PYYe56TTNeYGkef2KP8qaUG4wSW1k9cGqDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9Y76qNS5cViBVcTCFRINte3jlSvGO43M6mvwitJkhG0=;
	b=V+pP6+thDbR1YqZTEo7YxRofh+1Q+fD8tZeyqNqkHlBX0vR0G0fM1bBjKpmzinAnHFBW
	 GVf8n8sfVVwNq8KZ6152l9bkzLkXK6J+V5cZ2VIC2PcCMKYoUeQXoS/XDl923q0/+Fg/y
	 U4sbmAfFhiPohBkc+4GjqVcSC8XqzW+QLdAYItDcLAHSHCqOGKjjolebXaZ665TYibPOz
	 1NsE74RQpv30UMP3V1PwwN2+zONxtv4RqYD09mrpmIznXEKZq1c71pft1QwdujRpX5+xW
	 cFWt3mqUMNETwtAFbtw1Hr8GLZg0R77F9zJORPNZKLNwOp52/pCL+Nb+MS0giinD/YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K8FHeKgz;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E79F3606A31A
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 16:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E79F3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K8FHeKgz
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3873d290514so120933eec.1
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 08:31:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797093104; x=1797697904; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Y76qNS5cViBVcTCFRINte3jlSvGO43M6mvwitJkhG0=;
        b=K8FHeKgzzX+a4gU2sGUgav6qMJVPu9PHo739Q9amJ4aC3mD2buUKCHywtW1dspa1aI
         S6LBo6COvcm1UKjt8dLbSTKGeMrzBQP88e+nS9pkzbmE5M+z0Nm+JbG4ue2V6CCVPiiv
         +veu1624hZjZiFfIs8y9e71MKk8muozf8qGSushvFfbacSb8gBZrZcQc35WDLTuEM0qj
         FTJ2Yaqxjdt44sTBxiAtQV/6mHXDayaSuQwcTgCbAj+sj8E19gnQ82BnPsi74Er8qrAD
         I58i1dFwr+NElNebhxvd2FhJFNCJtZHvDHqBUZckW229FW3Zp/FHbG3WJuaTMOSYQnNa
         meLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797093104; x=1797697904;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9Y76qNS5cViBVcTCFRINte3jlSvGO43M6mvwitJkhG0=;
        b=nUpCyJIjUiTz9F+VPXVzYR6ozTpSB//vKVDkWkI5mxO7ahsEILiOVFLzM5VZR0im7E
         2v12GxkrFQ6/b0S804IyN1BflQLQixAUMvpRla0JRHObfKAys7/JUWmv3bKM+JmDk1Ct
         GoysC5oKUBCylLH2DSZUW1xyEsi+z/US1r8IBdoaLJFA18HIXk99nbmQ+9Z2B1pMAZYQ
         v2q8BkIkthCKfbrzEx/zKoPShrbZ7Bf2YAZHzc6c/sgVD/qO1t1JIJPmIOy/YGU9KTm0
         nE//16mDkzCz6ka+6UKnqrOYd8w8W7TAicuffNkpvsRKTtTQPO8PErJJOao91Ga5X+Ld
         LINg==
X-Forwarded-Encrypted: i=1; AL+hErFsERZ7/1nKD1jlzlIWkonI283G73Eeq4pipqFny4NwuzHOs0S7Cb3ESWYh3jJJJxDQ79ts1D1+9qU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWvA5l+Dih6opCBq+YzxdhKAS/xuD3RpJ3WA1V6IYh6wPieYB2
	yiDNOqTQcSyYuC1xuBx+fv5zg/msy09IJ4JuDo4xVIEWY4t0oED5wfXF
X-Gm-Gg: AZFdTZehbgagdG3HSG/MvnijatM+SP/k8POLSgpQnQIJDY0Yh3drXg9ZgCBn408XdTJ
	BXHs6UfAy3isGZwA33FNAqCum8H5kWipWPuhaUuGX0J7RWruwEEYeO7uOc/wYO/ZEahpqkJji/6
	Z93LLACeXW1JcmTN4yK//0AhTGX/DXEgA9wD4bPApUu3iwKVGLKH9xEQHU1eS9rJdYsdTbxqf6B
	YN0N5g5mVBzZTSftExCfwM0Mx681TA2EuEJJmGa1V/+gedPVUtH5u+9QQxOgmLAGuyC6p96dfgU
	FtYi7pV0cnx3F0coanDAmOoVPM9UYa4v2ncev6gXZFvlgh7RjaJpoArYrEpzp9ucK/txO/Vxjwx
	fnpY34INGHHy+O8k/TjnooGxS0vV3H3+FykRnBrNrP/tUcVXDNtptpQgLi8N0QFinoC45uP/oHS
	5AUAT1b9o/afp58R5Ki7YfMSWqgALjsvRu/7LVNn8xUlxR9XPDf6W+Amp10LQ5puUW1fqWcKl51
	vFsdM8r9clxaHosG4pGE6KAfBA5KE5QQc8pUIqrUDrmUoFHQF9CsTaQ+p7UZxNO4Stw44wxvlEA
	ko0eq2f6hbAaOjFuvvj/PbXo93fLn9e6miyEPibW84eDiPAJXs3yGiq223t1iAdKd+jsTLGxja0
	eUGGCgLRC9RLawTRA0Q64MzzDHTQ6SsOXpTOLA/YMXmYMxVlSfYilpSZyO7U0VQRUrKY2ynaHul
	Y8YEbOudY=
X-Received: by 2002:a05:693c:87d6:10b0:36d:5fbc:8c8d with SMTP id 5a478bee46e88-389f480adc5mr3040705eec.2.1797093103762;
        Sat, 12 Dec 2026 08:31:43 -0800 (PST)
Received: from localhost.localdomain ([2409:40c4:28:50e6:2c29:34:4d10:561f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7d6sm8558267eec.5.2026.12.12.08.31.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 08:31:43 -0800 (PST)
From: Ayush Kumar <ayushkumar2.0ds@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ayush Kumar <ayushkumar2.0ds@gmail.com>
Subject: [PATCH v2 2/2] iio: temperature: tmp007: fix out-of-bounds read of sampling_frequency
Date: Sat, 12 Dec 2026 22:00:50 +0530
Message-ID: <20261212163050.98529-3-ayushkumar2.0ds@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261212163050.98529-1-ayushkumar2.0ds@gmail.com>
References: <20261212163050.98529-1-ayushkumar2.0ds@gmail.com>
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

tmp007_read_raw() takes the conversion-rate field (bits 11:9 of the
configuration register, which probe reads from the chip) and uses it to
index tmp007_avgs[], a table of five rows. The field is three bits wide,
so a chip that holds 5, 6 or 7 there sends a read of sampling_frequency
past the end of the table, and sysfs reports whatever follows it.

Return -EINVAL for a rate the table does not describe.

Fixes: 948b707df8d2 ("iio:temperature: Add support for TI TMP007 sensor")
Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
---
 drivers/iio/temperature/tmp007.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iio/temperature/tmp007.c b/drivers/iio/temperature/tmp007.c
index 4e743424f..32a399875 100644
--- a/drivers/iio/temperature/tmp007.c
+++ b/drivers/iio/temperature/tmp007.c
@@ -133,6 +133,8 @@ static int tmp007_read_raw(struct iio_dev *indio_dev,
 	case IIO_CHAN_INFO_SAMP_FREQ:
 		conv_rate = (data->config & TMP007_CONFIG_CR_MASK)
 				>> TMP007_CONFIG_CR_SHIFT;
+		if (conv_rate >= ARRAY_SIZE(tmp007_avgs))
+			return -EINVAL;
 		*val = tmp007_avgs[conv_rate][0];
 		*val2 = tmp007_avgs[conv_rate][1];
 
-- 
2.55.0


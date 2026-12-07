Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683370;
	b=ng67AeoKneQM5C2Tk7/apfmVT4AMLoCYHlrsD9Hbv3pVDoE2BPNmp3PWfl2jG/BV//kP
	 f9YBUYCipPsDDjFcRfq4W3ZK70HMGwLp9A3hWogY+jcpJ8vJn+sLaTKhqc8o4DtXijKdb
	 7ZPwL1ZDMeDGRcy1gTHVNomy4sSN9iwQNonK+jeykpf5N4ZO1AgeWELM5dRhIRnVfjeQA
	 FwKnswQadl/FvpWhZt+piOO4kNwxNKEn8qlILJCiX63JO+X6ILRrm07YADpLiSRksP8uG
	 Gy8JjItlmwcOlRC792TVdc9O4x89USaZcSMQWlBoXdzi0/pmBETnfS+74TgLi8S1neA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3IS3yVGDP+wU/4jOIn188MWfKupyw0jSqxoZYiEW6QM=;
	b=q7vr5unl16L08K7JOKozBrlf/rnPeXafsAvDE9K6r2ICqhfu9QH59q9YJoh/LeDhPzby
	 aR01yykjU102wCa8tS1gcBiEHfK64QntliFMEJdIWv/GZruM//febSZ/e6iMyLlWmzgIt
	 oZm6Y92em+MdwYw+TXIT6njl5C4Y2vwD1VhX5teJPJarKWcoyvx+mrO3TNBOwPyNKJvfV
	 RP2EGpMM1Znmomc5HhJUH0BzUC2QRwCeKLBLnJgvWTI0BQ9bG189ns53tQ31ARGJGCV/b
	 mHK2jBf1NbntD3B6XFj0xKov+IM3FrlwYiXqSeCFv0RW6JFP/vyLB+6WnqVvTU5ORNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zEtRr+qs;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF8A606A32D
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 22:42:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDF8A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zEtRr+qs
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33fb4680717so4455402eec.1
        for <linux-iio@vger.kernel.org>; Mon, 07 Dec 2026 14:42:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796683369; x=1797288169; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3IS3yVGDP+wU/4jOIn188MWfKupyw0jSqxoZYiEW6QM=;
        b=zEtRr+qssgdTkwLwZzO1KDcRdOzUUcsdAySHBKiVf7srdzU3c4RPBhTfEL5Apnm8cO
         WBP4IPA2UL3EzW3i4DiB55d4N/NBgcxNXsC9bqdWr2cnaye2MoLvUbMyUmgZRsmXFRMJ
         Jx+5JUIonMZetQAdD8Avya+BKzbLYNiMke8NYiTygeaZZHnxIn/4IazMZriJhKjBdQNf
         52asDEnWB2Mt8ZDlVWwPVO89aFGUCUXdLJID5kQy8kFGiVMTq5OK4dywzMCQQsLXIssd
         voMp1fCos52wYBs6fOSlaLanMpIMf3ctytrHvTGAlrvZNQizRdOcJ9/t+zghkQoycrKb
         gr9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796683369; x=1797288169;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3IS3yVGDP+wU/4jOIn188MWfKupyw0jSqxoZYiEW6QM=;
        b=e1Z4cBIJL8nH71hhiLxxM+pY/n1RF5Bn5Ag7nsCQtXeg6NsvTcTC4NYV0DpSGOHJLW
         3IenBVdIjD56vmHNC/fy9URIl0sg4SRLwm30d0nuoDyMaF8OWRnHH37Fe1nco2Dien5B
         5/OEYS7iV8NTJr9fFkvYOLJHJWnOxFY8D1LVqOtilOyZGuQCifg90WshXgsHkUYZXkmw
         nVOIgD7EBiPe/Oejja5Rbom6I0MU87GwaIxpr/0Yt4cUu62O7rVbM5vOQ11KFnO1Fzn7
         efbtpoyFb3x12A8jByoxwY/tP4H6khIFOyEZg3svbvD91FTXezuriaJ8ARcLYYC3ZWcB
         RXIw==
X-Forwarded-Encrypted: i=1; AL+hErHLlhj8vx/A+brrArwX6G2qOijqAvVX/Q6oHh+HWRpehw3O0wOX3AJUbB0lkGQh9trtUL7SGCZdnBc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXmZSFxAbrLJ0u4Z1WfDZlmXghUSG6VuDF33ew6mLh0HcCi9v5
	EzvaDb0dH0qTqwBdhM3c4/RcE746dPEpLt6Us/2WnjLquJ/nCOumT3P3
X-Gm-Gg: AZFdTZeRvQjDWy/ULIHqCQl7owrrNx5bsyxwDpBPNVuKZ+Z9xdpZI8yZAonx+rzNP9J
	6aRriaT6TQsElvaszuru74FrwEsZVATroeN28aQJU0ns7aA0rkH2USK/tlqyMH/8pEJUvc8Z2Ov
	bYAaeQvIi+39aLj0mZ7F+Th/vE2V/VLd6DolSrdDokDSWajequ8uiM0V83UIn2aZQPdnKAP0ueL
	l+NaMWu2SJ58/spBINqFh+5ieZY8c2vtNnQGL34z9pM7MBtMVq3K2gTH3FuwKsjIXa0gr0E63eP
	kF1vk+tcGx1e6YuZVS1mUGq4MsdJZ9YNQjVEEzZ8wO4PxJVUIKgssAn03RXrNK1QA2bG+STfwTR
	AeH2+7Q1XlWEyfxikQIU+uec1Fi+nhHHg3dep7LSFQioHEoP/YmPoTD9+Tk8V3q3zNc9MxxdPPY
	nJQlApW+eGDAju04qmzk8dM8DrWbSapixEJMWGNip1x+/12UfkxU1hwIgz2RDPCqaDxh+vyC2UV
	FRsOdQNrOEonwhYS/e+FpCWZWM68v84nXGcLiDvt/RoLWY1lttGbyAqKcYyEDCf4EwI+qj4ff/L
	hcN1D1xgz5/ncHo0rcjFb2wlD7T7cCvuYy3mhxKQ22X784YH9Dre9+FoiQpDTvPSWQr4jxz3D8j
	rznk8dn+oEEhotOpa6sblv82VJLACrn8lCxw+aRVvW47xERdiz365qN+qhiVWnuD3Y80BixoPLl
	KXfH03jpVvycGFGqTwUFE+Ea8k2Y+ORN5eZa61GlEDyg==
X-Received: by 2002:a05:693c:894d:20b0:387:6059:8c31 with SMTP id 5a478bee46e88-3876059b51fmr10108440eec.21.1796683368983;
        Mon, 07 Dec 2026 14:42:48 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.237])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm46467614eec.5.2026.12.07.14.42.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:42:48 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Michael Hennerich <Michael.Hennerich@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH] iio: adc: ad7779: write the fractional decimation rate to SRC_IF
Date: Tue,  8 Dec 2026 04:12:39 +0530
Message-ID: <20261207224240.391130-1-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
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

ad7779_set_sampling_frequency() writes the integer part of the
decimation rate to SRC_N_MSB/LSB, and then writes the fractional part
(or zero, for an integer rate) to SRC_N_MSB/LSB again instead of to
SRC_IF_MSB/LSB. So every sampling frequency change loads N = 0 for an
integer rate, such as the 8 kHz default (2048 / 8 = 256), or N = the
fractional part otherwise, and SRC_IF is never written.

Write the fractional part to SRC_IF_MSB/LSB, as ADI's no-OS driver
does in ad7779_set_dec_rate().

Fixes: c9a3f8c7bfcb ("drivers: iio: adc: add support for ad777x family")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
Compile-tested only (W=1, checkpatch --strict clean); I don't have
AD7779 hardware. The register names (SRC_N = integer part, SRC_IF =
fractional part) and ADI's no-OS driver agree, but Nuno or Michael,
could you confirm against the datasheet? I first raised this in review:
https://lore.kernel.org/all/20261205091856.59696-1-kapoorarnav43@gmail.com/

 drivers/iio/adc/ad7779.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/adc/ad7779.c b/drivers/iio/adc/ad7779.c
index 53e4a9a19b60..579bc703e36c 100644
--- a/drivers/iio/adc/ad7779.c
+++ b/drivers/iio/adc/ad7779.c
@@ -301,20 +301,20 @@ static int ad7779_set_sampling_frequency(struct ad7779_state *st,
 		 */
 		decimal = ((mult_frac(div, KILO, freq_khz) - dec * KILO) << 16)
 			  / KILO;
-		ret = ad7779_spi_write(st, AD7779_REG_SRC_N_MSB,
+		ret = ad7779_spi_write(st, AD7779_REG_SRC_IF_MSB,
 				       FIELD_GET(AD7779_FREQ_MSB_MSK, decimal));
 		if (ret)
 			return ret;
-		ret = ad7779_spi_write(st, AD7779_REG_SRC_N_LSB,
+		ret = ad7779_spi_write(st, AD7779_REG_SRC_IF_LSB,
 				       FIELD_GET(AD7779_FREQ_LSB_MSK, decimal));
 		if (ret)
 			return ret;
 	} else {
-		ret = ad7779_spi_write(st, AD7779_REG_SRC_N_MSB,
+		ret = ad7779_spi_write(st, AD7779_REG_SRC_IF_MSB,
 				       FIELD_GET(AD7779_FREQ_MSB_MSK, 0x0));
 		if (ret)
 			return ret;
-		ret = ad7779_spi_write(st, AD7779_REG_SRC_N_LSB,
+		ret = ad7779_spi_write(st, AD7779_REG_SRC_IF_LSB,
 				       FIELD_GET(AD7779_FREQ_LSB_MSK, 0x0));
 		if (ret)
 			return ret;

base-commit: 27bae9cc834c13108eb5f362da8f3fa5904a4955
-- 
2.53.0


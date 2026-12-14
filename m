Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260008;
	b=dhAyv8/tr+HCMnlGsNZWeSeSqXE2WAd5SO1zSu7RW9Ry4m9EIl9xaYirz4vBTZ+TEA26
	 nqtu7bAWh3FuYrTOk2x8QB6jV6NvJWO1llzPk7bjhmC6H3+eX/meeWa+l1B3gQ1C57OE6
	 t4ynR01zXzSOoC1wQ+k8zcDLnO/ynrD/9ezcUsVNLVbvOHTP/jIdaFq2qVCpNaXzkdM0f
	 TMc5u032ZEyTlQ1FSFEKOwmVljx70xvBiyMkSkGgurshSHwgzhefFSRtmmaYeZe+QvsUh
	 xihohrN81KM7JGHwpN6bxQtvEcgRixZ9QDeOkw6O1HwFKqKJnROJHgpxRNqBU1X/zxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wWlvn95d2vxhluyh85d6jkKPwJDtPt5tc0y98a9d0PU=;
	b=exVzi0YESSmM9o2KtEf/uz1mSFWDzzZVbzMBMMYdWb4Z0BwsBMYWCbRxKWTPPg73NUei
	 dvFL6+o8LJmC3i+ZMByTrSu+TwmO+/Q7ziU5jSKpjvWl/ABNlIjxrFN4Vzr1YjoD+Nr/W
	 8f1MaprNHkmMiL+87BanmMB+zQzZZyv3aSm8/smrtaKeyQiIkN0YufbEyAIk7La1JAAd1
	 9owrYt9PE69Ql47e20qXTIqItTwgAUGu1BQwyXuFb+Z4XngvxQkAOncShCAxD9jQGTv59
	 87pMVcqadOsa+zUk2RJcuKbAiVt1DP58j2H20420KY6APqZ5DqI8NJEYbvWcniMVk0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ghlJmV3W;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D8B606A31D
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 14:53:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50D8B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ghlJmV3W
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f47b6d9f93so23473005ad.1
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 06:53:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797260008; x=1797864808; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wWlvn95d2vxhluyh85d6jkKPwJDtPt5tc0y98a9d0PU=;
        b=ghlJmV3WfzHsnx30gn/niftUOGy3aZlzG4lak15AvqN+w2Cg0NYSZmOytZ5MqM6cdX
         GtoKfOwoTCXDZGusFqCVi8R6No+yUAv6IPALD1pBdJYQnm+wbcIjfUZejObd8Zwlfev6
         Nixu1e2N6w3VRVg1PIxb3EnSAU8TZZ2+9hDpqxHzGNY1zyxhTcqX6WkIZA2Jotz9ko+D
         IgL7daSY0dNS9QYp9kQmeY1ljA/qSQdUXIt8Y8VwXZmLSqZFu0Jb1nQUMCVMbxTnfRn/
         gyDU2sWjmnkxIv0jEBkiShl80vx50wj9ov6nX7h/tBc9IFJZ3FBq33wD9SytcblsMdpF
         687g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260008; x=1797864808;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wWlvn95d2vxhluyh85d6jkKPwJDtPt5tc0y98a9d0PU=;
        b=SxOqmSa1CwI3s9SPIgUhYtuBbhgMHER77/lapuKV2HiNsLXiv7zOdlDJEuG9CT6Op7
         b0/DktIuL+nJIdxXgovuUtsp/5SIOr6/0bi+LTRNK/0YAro1T+vdUi0uX5wx3k+PL6iB
         ngcAiSQF0J8vBwAGk0pytuS9TPcN3pxZ+30t3HL2CnclZIBi2TsXrq2EZnBrUNgVLSsW
         IEEKoT9AAU2EoFOrVAAs1P33BX3qG5GuzpJRcpsmsXzx+ZyiNwd7wqYfb0flhDsl3TCc
         VAHlER+B5C5oHTLMKNiM2BxKLV0FG+yr8WepmI+KlrDGWMla0bIiwRkTlD2dbmSzZLiO
         nI+g==
X-Forwarded-Encrypted: i=1; AL+hErFjzjr8iuHskRyv1sGNczxfGPxHrKWDVrVosE7GzwXOHkyTO7wIsHF75gWWdU7D5euRnk0MjWMY0uM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/bIrv4+FPzbT0cnva6rr/o2MW05ez4HFpim7/me8o1M6hjJKu
	uoFgPu/k+eF4zddreZR+ZsFk1wgd4mNpdCqcHHSaApNHd4kCTxy4NMXl
X-Gm-Gg: AZFdTZdF/YjY9exarwbaCcZBtvXzRF8kVoUefeNFvUXVg+xFh06zyCumHfV2z90sTBM
	BzzQh6nSx3LATnWTfRXA/NYc+4h+xea+KcTHswpvj3C+RtXVLhHcEvbv3ygjM6z6ckxeW2ck3uJ
	FrgyFRLE9xaeyDshDxLKHnJ41vHttcWTn9HZLRBz0UDJHrYsKA36vjrHo3/8ctAHy/Hn7lNHZ2T
	ZVq2KBdZ1rKDqDC8Xu0Tuqx6NSyjJ3cTjIhXhK4h4Ui7emQz4Iqp1R7lkHKp9X7KlJXi0L/tZf3
	Nv9nN1jCdFq+eGcjhBTfHxI5iRW1Ec9rDEnoEPqXEuImGLFigAj7eUu0VFUgPeifnV1opfttGwg
	vpojWdvaDeTY/07S0UeItGInrjb81+U6ngDPuGnC1slUgkir+MQWQcHta+lJypClEWVnE+ZR2Bc
	em3aBufuPunXs5wHYDg8vuVpXlvWu4zYIH/xH8FgzkVrLZr8MHeiolgPD3Ye3Xlmq49IixzxscY
	7FsqmORPT9bgAWN0Zt0uVM6cXLziy29UNkuHVYrlgl0BzLiD2iDaelw/UOh1flb+eBYPmP1ZDL+
	t+t01Q8aHjhffccAlJ+H5G1ZIVYL5WEd3+fVmc2IdzUlbbSTwudlRMqk0AyfGuEB0D7UR7hkz/J
	kfc58+dFkXDbC45/NVvpukJthIfR/H5aqKKrF7A==
X-Received: by 2002:a17:903:94c:b0:2ef:df75:337b with SMTP id d9443c01a7336-2f4a9770f4cmr46531225ad.48.1797260007629;
        Mon, 14 Dec 2026 06:53:27 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:b6e3:8617:d4dc:874d:91e2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71e28sm47389805ad.53.2026.12.14.06.53.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:53:27 -0800 (PST)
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
Subject: [PATCH v4 3/8] staging: iio: impedance-analyzer: ad5933: fix settling cycles readback
Date: Mon, 14 Dec 2026 20:22:51 +0530
Message-ID: <20261214145256.196744-4-punnaysharma805@gmail.com>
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

Read back of settling cycles does not take into account the rounding
that occurs due to the register value having an integer multiplier.
Store the adjusted value so that readback reflects the actual hardware
state.

Fixes: f94aa354d676 ("iio: impedance-analyzer: New driver for AD5933/4 Impedance Converter, Network Analyzer")
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    v4: include <linux/math.h>, which round_down() comes from. The code is
    the same as in v3. Andy's other comments on this patch are in patch 5
    (drop the casts) and patch 8 (one calculation instead of three
    branches).
    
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

 drivers/staging/iio/impedance-analyzer/ad5933.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index fdf331b34c71..048898a6fa2f 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -14,6 +14,7 @@
 #include <linux/i2c.h>
 #include <linux/interrupt.h>
 #include <linux/kernel.h>
+#include <linux/math.h>
 #include <linux/module.h>
 #include <linux/regulator/consumer.h>
 #include <linux/sysfs.h>
@@ -434,13 +435,17 @@ static ssize_t ad5933_store(struct device *dev,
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


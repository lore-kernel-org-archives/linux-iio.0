Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683298;
	b=FmCWHEQS4aeK6kpmH8ZixkKiHEN84GyQ5+5TvR34d+fAL2swolUUJMrARszUBLXpOAdm
	 nWI06N5U+Yho5F7E2Fz7a5Z6zsuR3xBEv8q04rJula4t3LE5I7n6EGQoidOugUfr3sM/d
	 3Usqi2cGzIoQxe2irtAABpyIqEeN7d+NbbST0jMmh8KNv1XS/kmldCkQIq7mJXjuP88Hn
	 X/p48SMoewqZRIA8VTnGN4KnayWFgDHwK5DxYogEI+AZmHQtkpNvDzfEpuyFsoeNeL+J/
	 9vTuDZT8nd99ct3NNeqMw/TFS9+lt8UXe+OBzxwvJEDkdCVeW8b0BvHXSGvdknL92tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L0jA3vcf4bXo8GIPeuZ6rmrtfY78qmb3H33ZWOST/i8=;
	b=2d/f7xCTOJtdCaHm6idNt6BvykkGpEp0FGV5gZwI/3731Lqujr2GKSfbD1HRcy1FNIBY
	 SxXna388ylF8RF/cJadHzlUHhBJDE2mW6vhbiEZvyASp70vqugRkFW2OWwZMHmNYvxdCG
	 LtSoKjXXQ5dhBUdP+2w6bOwjtSqbNFUZHpVRyv6gt5spwk2qTtZvp9Z/7P22FQXfOp1Wg
	 vdvQukg7YSH7UUUsdimcQCy40UUeEz4kt+S/DiS/ac369yikqnvl9Y8puv46wUwIt2yyd
	 u5hkpZWoeEASa6rdnekPKOaqQDIuxz5Zx0FozO6+IIIq1tDVlmc7ASQembfW1wt/1VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dmy1AcDZ;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D8B8606A32D
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 22:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D8B8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dmy1AcDZ
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386d1859e1cso293746eec.0
        for <linux-iio@vger.kernel.org>; Mon, 07 Dec 2026 14:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796683297; x=1797288097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L0jA3vcf4bXo8GIPeuZ6rmrtfY78qmb3H33ZWOST/i8=;
        b=Dmy1AcDZgKh1r7D9YvEF9ssrECMhS0UbLPfi9T92imIII9gFGC7QD7N46Zr0ugFWrf
         W1Ir3wjhOch6QOsD7U2TZPgvsw8lR85nWn0UC7g5mTAtTAhNUYWGGKDpdhB7VG8t0J02
         t54B06TA2oq7GMS9cj2/mO5erFR9O/ICPY8II6Y0ngD+wkGRT0UCytEDTPahwEtqd7eP
         pWuh6a0xQTCVPcbpZN1CPI4Cxig8GLMRXJI+YIr6JB/AxGKTND55+3F7zYC1jdqb5r2R
         CpmbbEdV2wMnToNh9qzvipxWtzedjtxKGu1pwmJnBPHupJ4kTV+xuq2peTwlyiXr2+xj
         C3DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796683297; x=1797288097;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L0jA3vcf4bXo8GIPeuZ6rmrtfY78qmb3H33ZWOST/i8=;
        b=0TUkxIbTjzchVJj/DRXqeloDf+g5gIuAcyJpe7Wg+jg/Jh2Q7JS+DTlYNV2ojGm3iN
         Hea8fpgZeqp6abeRiUzZFgxicLkq+tZYa1400tbZe1kyOMFeUUVaMaoQBN2bCDQbJvO/
         OXDNik50Z7QJAsB0cH1ET8mJUxhyhKDxBkfolx77yh+3ZMUmDAUT7E1SLGNlPvdNVXg+
         UBBc7uYz6vnAGrCRLkt5UYHeCkmSEpSrDhTQ/Htjoc22JH8n+vtgfJk6vThu2scH/zTa
         4HQ5FJLa28FUCV2296fD0Ubr3z+Wx9DBncoWTp7RmzAVCAzmWEc+jBrnhA/TMFtxQV8v
         SCkA==
X-Forwarded-Encrypted: i=1; AL+hErElSeK9vhbfM18KO9HZaPcIvOq4c+KBg/pzoApSWQZ8eTrDFGEkP3so/VFFq/HZQN8NEsoFH6peFtY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMW0OL6YYwHroJgcEvA29JvAfH/pZ0ZWmBTrQYaMeufs30mw9D
	uF4U359ych/Ov3fXFPrjT6ea6kcwwfEIvZnicnf8v0WJtfujSSjCw0P+
X-Gm-Gg: AZFdTZdPc4F3T6wBNtzfibZK+bRgKJxtSLGwtknXpmfMwiea5CT73UyIUd66ChgNifp
	WSOBihNUNjvRZxOo+mgIvljfTjzyxggc2Of3YAsUZFwUpXMIwytABqSkY7glMEDdfHskjB6h1el
	9/+zskvMKh61Dq6FdXiyW+WDgwMfOcu1CDW9rQaOg8HNQY6vw8nASRqN5C/8Af9wOrvfT26VqVg
	VeoDi++h3PASTl/HPv9KUFntWYC3U97n3xIP0Zv2ViITxc1ZUU7yP8ZIIkzH8H3KYEQ2b70YME0
	0OKtml4H68ekHI6OqPlXX+KaMGNHlJgOu42bf7aQ7Mw6nQjz+TQte84k4Xk8/p+be1J2phot3d8
	hRpIp7Et2nJ7ldr3SvOcYlk7S0Jka3YYNhi4PFDTyJa//AGE27FFA3lC7G/Wf0ofjBg2QTOgZ6O
	KzWcZPxVjTTIRWyT56E8z8/mIJsGPKpXwl4xuTisKR1cDK6SBXkZa8LvtT6xq4XtPJr/c1tzysT
	ms8NL9c9tqmT4/belGhDyMIjf2LAY5ce9J18B1krLhkpKBjEM7fEQTWiTN/ofrz8rbwZgjL0QMy
	T24qk+yCQnCq4jzxO8myfV2rhtEPEUHMS29AHZlQ9JQqdmZXskPVUad0ldFnHBEw/0HSHNlYvSj
	UKR0FcOgZ5oarFT6I8PaFd6uB959lvYuSnvRhEbTmcDyXSFKlxXtsVeR7fqUxOMyXwlz4wM+lH/
	lITLOuQ2lBlkxtMPIA5+eheqfhxUpBUtFDOJrl62jO8A==
X-Received: by 2002:a05:693c:8942:20b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-389abcff854mr901604eec.4.1796683297305;
        Mon, 07 Dec 2026 14:41:37 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.237])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm43525727eec.6.2026.12.07.14.41.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:41:36 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH] iio: proximity: sx9500: fix raw reads after the trigger was in use
Date: Tue,  8 Dec 2026 04:11:22 +0530
Message-ID: <20261207224129.390760-1-kapoorarnav43@gmail.com>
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

sx9500_read_proximity() only reinitialises the completion at the end
of the read, after it has dropped the mutex, so a complete() that
arrives when no read is waiting is consumed by the next read, which
then returns old data without waiting for a conversion that includes
the channel it just enabled. This happens in two ways:

- The device trigger has no validate_device(), so another IIO device
  can use it. While it does, the CONVDONE interrupt stays enabled and
  the IRQ thread calls complete() for every conversion.
- A read interrupted by a signal returns, but a CONVDONE interrupt
  already raised can still complete the completion after the final
  reinit_completion().

Reinitialise the completion before enabling the CONVDONE interrupt
instead, as sx_common_read_proximity() now does for the other Semtech
drivers.

Fixes: 59bd0427c01c ("iio: sx9500: optimize power usage")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
Same problem as the one fixed for sx_common in 1/6 of the series queued 
for the next cycle:
https://lore.kernel.org/all/20261204162221.923093-1-kapoorarnav43@gmail.com/

Compile-tested only (W=1, checkpatch --strict clean); I don't have
SX9500 hardware.

 drivers/iio/proximity/sx9500.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/proximity/sx9500.c b/drivers/iio/proximity/sx9500.c
index 510def55b47f..a2dc879ccae7 100644
--- a/drivers/iio/proximity/sx9500.c
+++ b/drivers/iio/proximity/sx9500.c
@@ -311,6 +311,12 @@ static int sx9500_read_proximity(struct sx9500_data *data,
 	if (ret < 0)
 		goto out;
 
+	/*
+	 * Forget conversions that completed before this read, e.g. while the
+	 * trigger was in use, so that we wait for a fresh one.
+	 */
+	reinit_completion(&data->completion);
+
 	ret = sx9500_inc_data_rdy_users(data);
 	if (ret < 0)
 		goto out_dec_chan;
@@ -349,7 +355,6 @@ static int sx9500_read_proximity(struct sx9500_data *data,
 	sx9500_dec_chan_users(data, chan->channel);
 out:
 	mutex_unlock(&data->mutex);
-	reinit_completion(&data->completion);
 
 	return ret;
 }

base-commit: 27bae9cc834c13108eb5f362da8f3fa5904a4955
-- 
2.53.0


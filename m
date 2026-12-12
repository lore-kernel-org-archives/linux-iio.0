Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093101;
	b=NFf3paudxNqrSBofd7l9O8/VzBsf3JYICrvo2Cuthy5Gm1Guv1NBO/KS/3UxiQxYMfX7
	 5RMiaSCB+0j0YfYZWIlLdYVqfTgCXzymjrNmiL4HuBSCvjiXVVH6+gQ5BpnWNjX9ekTFQ
	 D+9roMzVJihwNIp7wLVZePKUENqKQIDsNFOPYWHVote+J2lJ8OandV34/+KlYCjwAJf6J
	 QJQGWDPGwvXOgvkkcIddvbPp81uXX8soM6IXY8hyhIDconjn8jtaKDRiflz/iEm+q1w9u
	 EKgMC+nYBxlvu+XnVC+RW8FE1RaKPlos2jyoiZUIb7KRCnuegPmWwx4jNhCyOFH2n4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y5l57ekLuC5ABesOeu2eIwr8yGwLQI5SJXV9jt22m8s=;
	b=RU550lzY+Gcv5Mo/oeppWkr+tsLv/xKDBd3ZdzKaT+050iW82QjesSfTkxglX6uBV/61
	 /jTuBAYjfeIntYC/AYWHmy6+3/a7mumnf0y/dU4NfC10xKV5A+K3DnY9bgPkl+3/bmxba
	 BnlRBZNKqpQme6eSd0Wk+eXJgrWyuxAQhnTYFv0hN+Bb5DzKAD6OhLgrAq8C4B/kt7X0I
	 QjEWkIzMlhLlgyZLk7XT38P76wIu0zCNKREEoQX8WvOfOUVvZtqPaOV1kKSMokQ3xaGzp
	 YRf7fYM4y6jfYp80PSxe5BNE1XteOz1vFijgyYzgbj8f0jEWUzDig0QYdxAteLdTY4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nTlyKsB8;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED34E606A31A
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 16:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED34E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nTlyKsB8
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386b3524415so193321eec.0
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 08:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797093100; x=1797697900; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y5l57ekLuC5ABesOeu2eIwr8yGwLQI5SJXV9jt22m8s=;
        b=nTlyKsB8V9v99z0jKwYKm3n/vxVBv0k7pLa1hK/AGOERWoggktWvNHHryonSIOnmAA
         JjnpYdkmrNUim8CruKRSB/ClEcpiOsaN7SZpZu7/WqGqLzpwJf57GcPfoQdryWRBrnEm
         YWwfx0WRUKF5t2t1E/SBO7nh2jiIGMX+3iUD5n2NiOGegoR9v8BNbQ7anglBelJMb1Fx
         9o6/LtyQDRW1wp7HkPwXDaOR+Ufrm50Xet1ZhegRKGHj02oTsxr8rFAatSTkYvzRqTzv
         HUM6CYPGCYHWqDzelmG6BnawpOUjlDua767ikpaTkA80mvSNXlzrJwPqoZqby2zAoeyh
         H2Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797093100; x=1797697900;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y5l57ekLuC5ABesOeu2eIwr8yGwLQI5SJXV9jt22m8s=;
        b=WOokV4gnJUf0Xms82p5izOMCmXHjcOnYntyhYLBZoGmoaDf/cZkE2OgdTD6g9DKurz
         gRjRM+TGechxZJfXwKZ/X1Focv56MlXXqJ+UGFaBydwRUTsCMHN4Mwbhfh9q/J3RkG9X
         qshSL+akU611mv4G2X8Z8jw7uVMyMSlPrtyVb78AQySXlqx5eTL9rQVZ/QGE81A9ZHwn
         zHsIEPO7OVdIQdjWGUdYbDiQBpclE1FzI7aBZ9uFOJliuN67LkKYUXanPFqnpckqEBs0
         uKWRE3Mc6hiNM6B7LSmP/Z/0kVYw4cVIPaD+zFeW9JJpvmYz0dvSfEUQpYUzYAzp687c
         uOqQ==
X-Forwarded-Encrypted: i=1; AL+hErF/vHqwKUUK7XxkK5qT8oM+LRp2HvFSbq8cmOHqBrfC2ot9s4n2FowUQMKdAZIUJk6Xl8MlnAYbPLQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwXZppr1aJ3AIQUXke6m+CRU0oRi8JDTAn5tTdClztK3pB6vgE
	id0iKTCKND73GaVVdrBkGfKsXxAkV+A24uVLLlGL5wY2m6w9wrTIK4YI
X-Gm-Gg: AZFdTZdYqAxhpncOni03aivzCT35B9z9pihwPPtlgz5kdI9GSnsd9JnyL0P0gjVW5Hf
	IGsOt34NR2pls3biPuZX9B/4wJRgCZ1PsEHjRQ8bdHDHxsfOspntQFoVNFMkrFJ95KPFdAxv1m/
	mRNBa253WozE4JvVbW0M+S7BXeEQTzOjdZ8Az/W+tdj7RNDYxqbGo5vD21HlW4eJo9LzJgDCSTB
	Nebt1KZVsHpUG+7GJa5AaKVZ4bYUe7lvhLNjQsuOo2nEm8teJJQK1soC1zwd3VDfNCFjcJwLNv3
	190Je0LxwS5iL4lxLozlcspDWXM+S6Vd/QOCabdzpHGSBlFVA6L/8bz68za2Gg9PhHdQ04xeaBY
	PUA3XyFHNCMFnR/l6PXCYelckOB1VnV+HDgpkwqqSFe/qdRyRCBsRtnMWfKmJ2tCwN2SWIvWCt7
	wGAHuHJJJ7uH4HkvR+PJV4xBFEKOG6OpJ8wW/GTVoMl+L2U2NXxPvT66AFERR8XrySs2EbKpGrr
	U1pf0Gke3liaCAJjm9vy9Kj4ewsVZLm179tCp7NW5/THrw9yUrjCJn4lRxsVrfx46RmivupJWRl
	33O/X8T482tfABNlESGbeEDaatMBCmKjwj2BsUsmzWTktFF2sN5XkfuTBjMT21ciHB9zDa9Fif+
	3+OK8qqWI9WAaXdta/Qb4W9Z6hT8wOBLXNa4eha/ZMx8we9ec57mtxUQxvnN9ZYliBo4cUbxnH+
	PTSnAI9jDE
X-Received: by 2002:a05:7301:78c:b0:384:cea9:a109 with SMTP id 5a478bee46e88-389ea3ee7b8mr5999259eec.0.1797093099909;
        Sat, 12 Dec 2026 08:31:39 -0800 (PST)
Received: from localhost.localdomain ([2409:40c4:28:50e6:2c29:34:4d10:561f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7d6sm8558267eec.5.2026.12.12.08.31.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 08:31:39 -0800 (PST)
From: Ayush Kumar <ayushkumar2.0ds@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ayush Kumar <ayushkumar2.0ds@gmail.com>
Subject: [PATCH v2 1/2] iio: temperature: tmp006: fix out-of-bounds read of sampling_frequency
Date: Sat, 12 Dec 2026 22:00:49 +0530
Message-ID: <20261212163050.98529-2-ayushkumar2.0ds@gmail.com>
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

tmp006_read_raw() takes the conversion-rate field CR (bits 11:9 of the
configuration register, which probe reads from the chip) and uses it to
index tmp006_freqs[], a table of five rows. The field is three bits
wide, and the datasheet (SBOS518E, section 8.3.3) names CR settings 101,
110 and 111 as low-power modes, so a chip left in one of them, for
example by firmware before the driver probed, sends a read of
sampling_frequency past the end of the table:

  UBSAN: array-index-out-of-bounds in drivers/iio/temperature/tmp006.c:114:22
  index 7 is out of range for type 'int [5][2]'

and sysfs reports whatever follows the table.

Return -EINVAL for a rate the table does not describe.

Fixes: e5a639421821 ("iio: Add tmp006 IR temperature sensor")
Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
---
 drivers/iio/temperature/tmp006.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iio/temperature/tmp006.c b/drivers/iio/temperature/tmp006.c
index d9f6449ec..d9ba83f40 100644
--- a/drivers/iio/temperature/tmp006.c
+++ b/drivers/iio/temperature/tmp006.c
@@ -122,6 +122,8 @@ static int tmp006_read_raw(struct iio_dev *indio_dev,
 	case IIO_CHAN_INFO_SAMP_FREQ:
 		cr = (data->config & TMP006_CONFIG_CR_MASK)
 			>> TMP006_CONFIG_CR_SHIFT;
+		if (cr >= ARRAY_SIZE(tmp006_freqs))
+			return -EINVAL;
 		*val = tmp006_freqs[cr][0];
 		*val2 = tmp006_freqs[cr][1];
 		return IIO_VAL_INT_PLUS_MICRO;
-- 
2.55.0


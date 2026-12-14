Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259999;
	b=bGzJrKwU1kKHvxssxuAAoBFdNYvvFGfFupItVMiczbw6vtuQ0rXaCKu4NNOZVK/pNgXj
	 QPeVVK/cQFq++AfY9J72wyYxoxi36VEoqnqs6I9VGwk63MFVuuPZyYPXAGFgsNZxcLjv6
	 o10jIedZnCRi49a8RrtXvS6Rl2QFs4UCdDYe/cto552hI2oEi7gaklykVBqDVw8HUDlG6
	 +SgG6dnWkUJVMX490AKNXPOqB+yLopH/yUSJjfhr8xc6+Db3IUyJ8JBF5pEOsYlbswGGZ
	 JRkZ4Vh2BrF8ZpUQVHhNl2grhS/CFy8gWv772I3vHOBEq9hY+hwjijzy5fSUKStjAsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3U+nm5JpNRFuJMc1zZ1oJd8g4m8ujQJQIEZliakW6CA=;
	b=bE/yp/KonC7MQ/xUrRKcCGkiVmdFjL8qowVYJPp57VVSDzeS0bQd4SQpcCt/xgQa/l1i
	 Lj4eYePD819fXGwolgxYFSxx9PkXyBEC54iDh8wxwTfYDiJVeKTINuZ/U4SQKawRyFqmO
	 StFJo4dgLBi47Fb8uSV1NMx5Vc5it+8FqGe0s84trIolXhZdFR+DpScAmAJh31qr5gkV1
	 yzJVFXtC/9OSE4nk00Bt5bwtwWAkcEnA5X493KwqD/i9ilf6Xsel9TmAR9SZOPRv4lVDz
	 qqztgnTWwwmhW15xz0QKpQdQZVlzVcBFmBEH8sb1eM7lHZu7PABEkeXBABe2MA8timQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="y/Oialy+";
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC37606A31D
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 14:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FC37606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y/Oialy+
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso936785ad.0
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 06:53:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797259998; x=1797864798; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3U+nm5JpNRFuJMc1zZ1oJd8g4m8ujQJQIEZliakW6CA=;
        b=y/Oialy+KctdwXkCCjOQKi6YZG6iOtz9vA9E5CsjW0Lyc6ZcqC9fFDbomrKM0ESU/u
         44RkhaBEgYTneChP7rQdrgQocxFhwMVuW8SPZRDath53aIC+e6jyun7nTi4ZxDCRT2at
         gRVyJOhR2J3C+KsEgvPbbEDX7mw1ad52AMqqo/+USH3tQPi0IZh/7rg74oMucTpaXB+V
         HJe5f6xQlPHGzJYMU5fJr3nOZUdWC1qLCE4vfMn1BaxGlZl3Cgg/hQrTV/qxYtsTLJ1t
         TepmXo2HmM2I6jLwErox/mzhq0wfG5EVwp2sOljymwK+YIGAKnTaZve08MFelpxU9WCF
         ygSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259998; x=1797864798;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3U+nm5JpNRFuJMc1zZ1oJd8g4m8ujQJQIEZliakW6CA=;
        b=KHjaksnsqXPq2ovcdf2GerqgXVQ1YZjarNhODkHwUOsdt6T/USCh06IRYoj+GbT2IZ
         bL8063gjbM37r2sRcTU6d+iaSOZ3+T6iF/q7JoRyvoT6AuI5HpYxfelJc2XM7KsmNMPL
         w0QKadBkHUvKPHUCyeW0FnmqV1FEuUrUPZFM472XpxUdb4lCXny+gI3D5VGeWLQ/4Xbe
         QJDE3CRXBl957uLKjWhfj+rJwxn/NtRz7RbjrND1pp7WanVf4jqv3sNe19Bujc7ME/wF
         t9kevgtKIuNn4CLSTR2d1f3JI+LMdXv8WlfNI6/0PrrY1qCkYt9dUtTKYehjyLF1bfFN
         /rzw==
X-Forwarded-Encrypted: i=1; AL+hErEb5r0/4OjtC7sUo0YUptipE/+RDaR5OTSfTL4PsFOJhHIZStj6V8h2j4820scylJ3lOH+AboAsGm4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFk3zZKKhir/FMyOGXCRh/8i5L9oLMSE+wYYudsA/PS9eSJ6Wt5
	E9vTozLi8ByTl6bp/X2GWwOj6XkmS1Sevkc33648SvYsx4AR/EgUVXU4
X-Gm-Gg: AZFdTZeJkSMYXfPPbhGFf/i7S6hm5zXHC45gid7CfUX2kdhplEvihZRRVcafzsMANGm
	xECDA+ceVogoNjZiWMMjl5FISpe4T8qfsQoTwxmjZFr1LFNNPv5QM46uGti8uX5TWml2SpnQEab
	3UYL2P22vPfe6M8hb4xJ/F4/GTNLn6QuT8+tISRr0NGGwLfavpnI2QfArQ/7XcgCe9l0HOVcaBu
	rI8vtqLrWBi5aA/NB+I7gfNYLf1FWmDjdf76Ts1JFRV6yF539HfpoJ5ksEcpRaft3gBDLUT8XB3
	Lrhn0+JAln2qb4BqxVSTG+n5F8ORzsi9NGw1JxAONd9tVSc9giHCFbeXMUvD3uzB55X/W+FTGed
	4djZ5FzDfc1zhYyf6MmIZyTciexY/REflv2t30NKiFKsM/LonxIzaf7zWbqKj4YZ4l+0YDDjXCO
	gi+9Ts9vufdCc7yBe+y6TUJ0pNAOWQQ9uDCoEM7+3v0W1ljv6R1rHKWZeCC3k0oeFtAtiHdxbG9
	8I90RJKWTjRaAFD2Kg8GVkcGOJBkHg4EjBz5IPPa3QKeYG+KjQuThOG4XTKS8jMqiKOGTpA4npc
	1xRTpRTRfL8b0uloIKzXgQKenRknLI1ORasXJqzwj/Yge2/XoMW1xF+73RBNkstk6nWYGQC3Vfj
	tXR9De5lrGfh2J1xmn48Xd6fT7nMt4dOj3CT7MQ==
X-Received: by 2002:a17:903:f8b:b0:2f0:5a4a:2d9d with SMTP id d9443c01a7336-2f4faf74468mr1830265ad.19.1797259997929;
        Mon, 14 Dec 2026 06:53:17 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:b6e3:8617:d4dc:874d:91e2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71e28sm47389805ad.53.2026.12.14.06.53.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:53:17 -0800 (PST)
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
Subject: [PATCH v4 1/8] staging: iio: impedance-analyzer: ad5933: fix swapped real and imag data
Date: Mon, 14 Dec 2026 20:22:49 +0530
Message-ID: <20261214145256.196744-2-punnaysharma805@gmail.com>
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

Fix inverted choice between REAL and IMAG when reading channels.
REAL has scan index 0, IMAG scan index 1, but the code assumes they
are the other way around.

Fixes: 32b5eecab0f2 ("staging:iio: Switch the channel masks to bitmaps so as to allow for more channels.")
Cc: stable@vger.kernel.org
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    v4: no change.
    
    Tested in a virtme-ng VM with i2c-stub. I have no AD5933 hardware, so
    there is no real sweep and no real ADC data here. The stub holds 0x1234
    in REAL_DATA and 0x5678 in IMAG_DATA.
    
    Before: with only real enabled, the sample is 0x5678. With only imag
    enabled, it is 0x1234.
    
    After: only real gives 0x1234, and only imag gives 0x5678. Both enabled
    gives 0x1234 0x5678, before and after.

 drivers/staging/iio/impedance-analyzer/ad5933.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index 51d73c5ab9a1..bd85cb37ca4b 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -624,7 +624,7 @@ static void ad5933_work(struct work_struct *work)
 		int scan_count = bitmap_weight(indio_dev->active_scan_mask,
 					       iio_get_masklength(indio_dev));
 		ret = ad5933_i2c_read(st->client,
-				      test_bit(1, indio_dev->active_scan_mask) ?
+				      test_bit(0, indio_dev->active_scan_mask) ?
 				      AD5933_REG_REAL_DATA : AD5933_REG_IMAG_DATA,
 				      scan_count * 2, (u8 *)buf);
 		if (ret)
-- 
2.56.1


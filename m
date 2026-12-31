Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746317;
	b=hDU0fu7ERE2GZpaekh6VpeoiT+XEzPGayrTkhbzSExaVw2WzOtlsaDmK2VYfER53saMh
	 Ji1t7gnwrcx73BS8102tKp26ffS3auZyvEAD6gAGNsSl7VTELjpwt86rA6NP//reOmMee
	 aCCgVpmpq6TrKWEhVrfZ32eNPuWsFf0d9WOwni810V5cvubQ/nnaXqqWmlQSv0HmJo7ND
	 XyyRBNtepDCBXdXXpZJnmsGZJqqDVtQ4XFkHgJiG5jGMo/yFYjO02jdf55qresukQ0Amw
	 buwtCdtBeANPpJq5GPyajolrQJ+a+3AgYTHdFzPqMRUUArhsLSSNQwuDUcjZhrJ/ixQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XeMfsfX8Tyf4A94LYUjJjn33WmwbQjwG9BKv3594q7M=;
	b=fVGeqPRKeDIcz0CIhW8QzYsT4kTSdu+Oui2bNJsp950b+HVhZyVDXqnbUqjxVbDCvxrG
	 M1OSsQhjqBCaleYlKcUdAleDsIfBumogTGRQCj7GWV7d0M1Uxb8MBEbyzoZRF7mOyQ456
	 QcM35t8Qs/yvYxj6uW9FXLN7bVrJrfM6MAMZMTJUelMFq5TTXmyxxIGbQjfzzcSzVvZNV
	 4lfr9WWjyrH6TG/h4MzPfvZysIJrwkDoH//UCL8qVZoscX6DP8X9ZJZl9D/NSgfp9X0Fo
	 iajXou53fKevzhfpCIzLjetBAC/kn9Z4Yu5bZr/SeoEXBToBZBrPDzpYBXNzD9kCMqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sPjfFT75;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B426606A685
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 19:45:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B426606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sPjfFT75
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38ab8092b33so12545364eec.1
        for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 11:45:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798746316; x=1799351116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XeMfsfX8Tyf4A94LYUjJjn33WmwbQjwG9BKv3594q7M=;
        b=sPjfFT75CPa1mvGy2XU0PWzrayx1m8JJTLXN7JRU3H39gqtlxs/v4WnSI8t5I+RwPe
         X2UbrQ26fsRKDLiRTJc5j6UMMDZfJ/pvIMV71vfzGrg8aLU5RTZA3ByRaVaKvFjJ2HNL
         tXE4vz3IDT4iuhEzPqT0EMNAP9kSNydqDr6d+87w90QOsm6pBRyMThzptEpOtYSeJ+5T
         G0peiXsCa2Moz0lZcwmpaD+C0ECG8qDBbAkzTkAg4ak3aBqL7mebANHSafTM4E+IaVQ0
         Fo6d96CAFmeUl/Ylen2IzVhqLKRl7A1iL+MR10SMTXW950FWeishG70C0kj14S+jPZFq
         ai9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798746316; x=1799351116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XeMfsfX8Tyf4A94LYUjJjn33WmwbQjwG9BKv3594q7M=;
        b=A95fbTHFfHkb+Hv8GkKpkYfKLaZzdqOI3Blu0s0Ezz5gTVIr4OZh5C/ZkTSq/+FDV0
         2hyWRtxqCqrHliewa2EIUuM87r7U7RHbWaodKs0j9GEce0NSAN2EKt0zoCASYX7dcEoJ
         AIq31m3hO75QS+KUdolTsSgx5QatD8Eq+3b4WMmWyNrhvKl/X93Kp61C3iPSPh3y8Oyl
         C4DyHQxcM7zIFWjYH0l3v1Sr9cau0mq3uhzLLsf5pt2I2yRo9Z2UKy1+QhM7y91nD3QT
         g65Uq3y23HrkAF/ecejKz64GBtsY9zx4erk9Jhm4S8mhXbQSlJHGA5mN98RfmU/2LxLu
         ZfzQ==
X-Forwarded-Encrypted: i=1; AL+hErH0I4U1ReDc31DRuJprp0GS+UH9/x47qJvdmM4rs+p6sUmIBA2Ee+VwaZ0fpa9Hyh7HQNQ47Hl1OZQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmOw3KlFMqbS6uJu3WBUN1DUrPlo3y4lf+hrwaUPOfYdayxgrj
	Kw8i/ewFyIeptb9+OPutX1OBnLPzEkKPyFhJwe+0UM68EjJiji2R0wzi
X-Gm-Gg: AZFdTZdhPnJAMhAyvVSybn7FCX2jjE18FYwD3oHi98Aw0VYLS+0Fe5HNGs184FAmoqL
	A7Fpmz9VOpFdqiixSK2v4EF1eH2lT3E8bcdxur17HRW9SZqiEnM7VAjUM49PVtwB3fLbuTNBztJ
	d2CxKgGBYJMUjy6MArJCnFZ6aOe4y1Fsj6BRzaj0y3dFstZK92qxZk72fgh5ODqWv0P8AGtDCJC
	zNHANP/In9AEcfnN7sgK6VKWmKhTx7ANMsrPzjmjdPShaRWhxY8vVBPMSSxGpXwVSEAjF6KiLE+
	6CiZGF0UWu/yRkXX5HOYzmN2XkpEyPqvq//6Ags9aYqu3DpceNAVCZbMw+BIhby/Pmd2cjZWUpm
	kHNIay/8zP2G29SJO1KScHMGx1Fb5YZmpsjEcdLhIFC66Eh9a3UEBiFP8rhXEzRf2TBNtMrsxoJ
	MFgu8UWRkuW7YFs4CeuD+aR9LaWVUz8EXJUiBFUyIi4sVsbkkf3jm6jMyfzcBOO265kD1vFLSx5
	5phi9iaBOvJViHp36sqS8kqYq971aI6KkaDqhXw4UVJHEID7bCLVmpuj8UePekF+KEIbHwPJhzl
	5rDjL1ik0fQ/FPtFzNUIKJAqJms8gEbTygYgFZG/ju3ITJF4cUJPcGGCzYTSUtm1wUVMXM51LkT
	w30qUftN5/XdGydtqykfM4gvgIXo1iIRqMWUMpBsZ3UoX2AfodvS/hfIxc15vOa20YGgwf0lkib
	QkbgdWIdB+s283OMQneOH9
X-Received: by 2002:a05:7300:fe0b:b0:38a:a795:b881 with SMTP id 5a478bee46e88-38b278b2660mr42501322eec.14.1798746316379;
        Thu, 31 Dec 2026 11:45:16 -0800 (PST)
Received: from mini.taild15e12.ts.net ([2804:14c:55:497e:348e:c8de:1152:4d17])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86102398eec.11.2026.12.31.11.45.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 11:45:15 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/3] iio: imu: kmx61: fix deadlock between runtime suspend and resume
Date: Thu, 31 Dec 2026 16:45:11 -0300
Message-ID: <20261231194511.41994-1-grondon@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231160655.52ae9b40@jic23-hlaptop>
References: <20261231160655.52ae9b40@jic23-hlaptop>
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

On Thu, 31 Dec 2026 16:06:55 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> > What condition actually requires the locking that is in here?
>
> If there is a condition that needs it can we resolve the problem by flipping order
> of runtime pm and the lock acquisition?

The lock is needed because some paths change the operating mode without
holding a runtime PM reference:

- kmx61_set_power_state() sets the mode before taking the reference
- on disable, kmx61_write_event_config() and
  kmx61_data_rdy_trigger_set_state() drop the reference before
  reprogramming the interrupt
- kmx61_write_raw() takes no reference when changing the ODR or the scale

They all read, modify and write KMX61_REG_STBY, so a runtime suspend in
the middle can be undone.

If they hold a reference while doing that, runtime_suspend() no longer
needs the lock. runtime_resume() already runs without taking it. I'll do
that in v2 and drop the trylock.

Gabriel

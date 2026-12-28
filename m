Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466422;
	b=PvAr7eNZgbI1ISC/MdbkhYa2ROaLn473dZbLrLA+iQYQ9avbu6kGTMQ9lNVr7ZyP1UNi
	 zTfV5sewEBgQAM685k+EXyMzP+3kzXs9hs4cXIoIMWd4ks6S7l0QU01LuUFF3dFM+8/zP
	 OGrdjNtgVQkJLz8RVu/jhPSmYmi1fKxlymXVPoZe6hr4yHSdFnklwNFT6/WZTHcH+Xm7R
	 QmKqNPq24+K1svQcxNQcXu940TSWGt5Parz69GeECsgNkMqB8vRtq1+4WnGgmxxc5DVi7
	 MfAOn25WfeAlmv2vnW6dQokq4fUSB9/sToF5OPeXNNOoUocPxgnRnE2Q/RXGTVwjs7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wG2iXL79+LS07yEJ2SPVNS4GXthKnLpSf6lRgbjbxIA=;
	b=wa+JWWPT8DdBn2t4ium1T38xGzxZUUODd7Y+TdpwJp67U7Rf2j7CsQzvqrPoSh7w2oIF
	 CzLj7hyBXsgN+oOfea+ulKRJ2z9xtiE4nATc4pXBwhGys2SKTFkvLFyCn8tJxfN0vXY9Z
	 L2kKPQ4NRX39Pn6XcUUDzg8n7QMmsV9IQH+FgwiVb+jnDXKw6ZdM+LIcy3e/aeIVGf04F
	 Le52ogxzlxPrbRMeieQjEwGToTGhq2v/XFqU8A/TvRRyynNDi9b7tAUS+GC8yAFATxfgN
	 tOtgk3dZOsT/YLaDR/F3QGkVILa5+OoHwrnOYRZ+wG39c5GoiFavvKzkvvJgGVJVo1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UrumitSI;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F16A2606A31F
	for <linux-iio@vger.kernel.org>; Mon, 28 Dec 2026 14:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F16A2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UrumitSI
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8f237ff31d0so2550389b3a.3
        for <linux-iio@vger.kernel.org>; Mon, 28 Dec 2026 06:00:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466421; x=1799071221; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wG2iXL79+LS07yEJ2SPVNS4GXthKnLpSf6lRgbjbxIA=;
        b=UrumitSIiYRLol6PbHNaGb/e90ndfEqZcceUHHuyq3cP0WybyhQxMfLFKJKpMjybsZ
         KREJJ5rX2PbtiDjv1VsBEvvI51TXgwy6Bbp5/v6HDxs2+1KUwWfGU/roShSsYKNhpPWe
         CYOZRN8/jWhNQfCzIv5qHc3+08BpmS5AGHlIReSjfGcGAttjxGeiaKZ4N7chofpsJew8
         AdrfvN3u59xmaXPL9XfimUbRwVYgJGWPCgblHejeJB01umu7XotirnYwqxSnhKysaeyB
         PHzXHdWMG22UH7gmldELbn0HRgPXW2qrE3RtIaRutccFvmgZem+IRC16XBzhpzrXtXEs
         LRjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466421; x=1799071221;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wG2iXL79+LS07yEJ2SPVNS4GXthKnLpSf6lRgbjbxIA=;
        b=hfFHn8gdgzxvHHcIfGEL9mzTccbtw1wLJ9dDveU0GFeK7q20eKmST4Y8ZCG/nUxqVX
         h7bjqblOH72N93/m5Qie6vx4QYJ/exX0u0cz1L7FMVeE6SntYPOPgF6AY56PLcA4uLRy
         Ks4aIR1jNX5LMu8VQy4n6U+hgWtO9dcrOeCp6iucVU8PXP+R8d4D3NbyvvkaxcSq4sWF
         b+yXvaJbzM27DTJhwc54XKf8IUQaiHEzvKGfvPkI4tGEIgRcr86PM0wbIfdJnik6iw+f
         Swpj8RSAAnRZ5S1B9sQAQUjbqN/upI/HcOSPHqVTS40cEWCykgZpFxrYT7PxOcHP6nwX
         8R+w==
X-Forwarded-Encrypted: i=1; AL+hErFip6luX8mBlVfTydPkWfhvRNveBP58BVzD4ihY7HaqVFGzdAOP7b6GxNPfyWSQ/s8kxoNRicY2F2w=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9LVqUyrfsNwalL0NQkRTPoIwW9ER1jNVBKqSauQpCfMSGRSX8
	XkseZkBdkjYnnSmu5NG7Qu+jYNUknoDSkcgTtXRQv6pblt4ZhGmx4VCO
X-Gm-Gg: AZFdTZcaDpEJe28RS5foe5LSpya2YVtRjH+oEHfLSydzNqh7SOwnw3cf6XYS7JcWDoo
	duN7244A7rzRk+DEx9yTJW2EkLaNBQRbJC+dvn96EGQu0y9LzOUldMaS2DMXyGJHGr/Tg4en6Xe
	OY6byUSZ+nbMZS2FRnwZd4ts8Zkg2FWnmgx+6n5ZgOrH6gylKtchhpG995JSE5qncaKKD106KUU
	zlyerXqDAsKLlbMitfzrLqoEp6zZBB3wF/nxq7+z/MJhIStE+VQaS+zHjLQXYT/dDlk36zr9GLp
	Q90lBKSeSmHbZ7MsxxzgBoc3yqgpcR2ZtJl+5RmjrSiam5V9MXyzkK3mSn+PVYbGviTSvrwU+Pa
	96asGCAO0gDL8tRV91h6qfK65yMzrBS9n3r2pES0ExEVR30vWo7bCi4or69l6RmlEWLIDSniD2S
	S1pcUbvfCQnU2H/OiHKHEaE7NIQrFj3UXKlJjAKuhjXAtTMVCbtGy06g4FB5AltmL8gotI4WnFg
	1Yq5ZXpguXsQ6+NMJl/25jMF17K30tIV39+UCFbTqhWAPJ3qqwqtZ56oinpuuv1r/lPr3qoRbaE
	DoyjDe+s3BJpS4erZIixBI4gKGEZfPWJt89PmaB8lf98jie2tcovZXhDCgfBeECoLNI1Cr6CaIk
	/WVXOpbQgBHzC0HlgbQTgvZgOgI6isj+EpUMwK0xu/c4yjaS4B/OTg9OTAGMUfKvwfsHVdyWFAp
	hZsg==
X-Received: by 2002:a05:6a00:3d55:b0:8e3:dad8:c440 with SMTP id d2e1a72fcca58-8f274c64bfamr14497307b3a.18.1798466421077;
        Mon, 28 Dec 2026 06:00:21 -0800 (PST)
Received: from Mac.home (114-43-133-63.dynamic-ip.hinet.net. [114.43.133.63])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm20872973b3a.37.2026.12.28.06.00.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 06:00:20 -0800 (PST)
From: Wei-Chia Hsieh <jia930222@gmail.com>
To: jic23@kernel.org
Cc: Michael.Hennerich@analog.com,
	nuno.sa@analog.com,
	dlechner@baylibre.com,
	andy@kernel.org,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	l.rubusch@gmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH] iio: accel: adxl345: Fix volatile register list for axis data
Date: Mon, 28 Dec 2026 22:00:12 +0800
Message-Id: <20261228140012.91621-1-jia930222@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261228101418.508bd3d9@jic23-hlaptop>
References: <20261228101418.508bd3d9@jic23-hlaptop>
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

[Resending in plain text, the earlier copies were rejected by the list.]

Hi Jonathan,

Thanks for the review.

On Mon, 28 Dec 2026, Jonathan Cameron <jic23@kernel.org> wrote:
> > List registers 0x32 to 0x37 instead. This also drops FIFO_CTL (0x38),
> > which was listed by mistake.
>
> In the sense that one of the wrong axis numbers landed on it?
> Make that clearer as I went looking for where FIFO_CTL was removed from
> the switch.

Yes, DATA_AXIS(3) expands to 0x38, which is FIFO_CTL. I will spell that
out in v2.

> > Changelog drafted with Claude Opus 5.6.
>
> If you mention it at all that belongs below the ---

Sure, I will remove it from the changelog.

> Whilst here can we just use a range?
>         case ADXL345_REG_DATA_AXIS(0) ... ADXIS345_REG_DATA_AXIS(2) + 1:

Sure. I had only listed them one by one for clarity, but a range is
better.

I will wait a few days for other comments before sending v2.

Thanks,
Wei-Chia

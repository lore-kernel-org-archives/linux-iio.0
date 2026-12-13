Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797122000;
	b=1lB+fUr5PTP0Nxj9qhRnXFS6rYTlc53UAoN89Tukqjh7uzU5++TUM7fvBLJOHsORzsIp
	 N5OXrg0YqVWpV+8RtqbfNUJGv2yR1IeC5OIFk7zOTsr1uXyCk1xnTZAaHR43GfcRrazPb
	 iwngOCBiJ7i5QKoTFwQMNQxMg2PeYywt1zO/a/qpF15kU94AZobLTSLdnbmyGJeA+nRsq
	 MHeq5vFjnZI7AMl3B5sGDNGinuoHt1zt/VMM13kXHAQPnA2WUvymMR/OekYv1q0fYXZ7L
	 fbyXWMbBZk+tnBuUMgpfhd7NaV0pf9KtyK1gxRSGWZRjoV+8vA5Zddn5HaT49RgQEqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797122000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2Yt/kKY3/p4CooU6HOxd5GjNr/joGxqMACN1GH9juH8=;
	b=fGIjxMD655qp3mVly7a3PCrTFqgCryNs7ekBSbuOcZVFRBl4Ag40ED0u6Z/Q9h832QnN
	 TxjqStulU54VzkyQ1rvmqciAi029NqImJQNsdXpyARMj9PeYYeGDRkguIl+iM/Vb4mIEY
	 lWvBs4rueq8d8Cfo0qHBoowjbvaB6E7bh22lnRWHHa8HjPg1ddjA2qUoHdkd3J6V8Kegw
	 IZnFetzvdlre8b/R4VO78V/H27crgy3x3eJIaVAnJwJ4XSNFtudcyzTn8RafRkWmQPCqI
	 c1JdMhKAvzhDa9BEK0EJxKTlb6Z0US2FYLI/mz2v2VRFH4POJ78PMed5qWLx4iIL1mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bCsvYdj+;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 083DB606A31D
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 00:33:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 083DB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bCsvYdj+
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1a3c08d6928so2682560c88.0
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 16:33:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797121999; x=1797726799; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2Yt/kKY3/p4CooU6HOxd5GjNr/joGxqMACN1GH9juH8=;
        b=bCsvYdj+pIN1ZcRBc4Uc1q1p3f+9WUJ2ImP48sxxkw+e62M8/nVO6on6l7BW7+8Wp+
         rqZKvK6fdSvpOydA33Q6SJZdmsezuEWedxUFAJjeJXP9ksuwNgmEUSFq88gtQs42G1a8
         9eHtnQHTa+CAJfVTOGXB17Y6KWyYS4cySM6bB/UbreBcFDquSKgyZAIx4fMGSriqLQdf
         YXl5m9gInd6RM0oyLzZKS4lC+J37HYNn84m0zcLE9lQTXviG/ogX3DbGxcfxDeAH/ovX
         raRTLCSSY/38zokv4G52rqqCZE0Zu6K9I2iquu/Lctjf46uCrV3XyS48XCatQH8yiViu
         H6tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797121999; x=1797726799;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2Yt/kKY3/p4CooU6HOxd5GjNr/joGxqMACN1GH9juH8=;
        b=GywNFhGfI8TRjGlfG7Og4x2Z+1+k/GMo5zzV5q4/bQseIBBYYVbFfXwUue7/rT04bv
         4thHjTSAXIi1KEGbEnP1GsTgsudfi3cvqQGNt6KUWN1eJwzn5x8a3a1dCb/p0Lk++267
         yhOplE+BhpHBQiuHYMvxDGekuCvk16X73PwhcUQd1O2P1HXEoiwu6dGUxa7ZWRMl1Cdv
         0dhoteZ3algws0K35sTJj0250CFyMmklall3RhlOlGTEKTJMhVYhc0AkXPADrBt9LtHa
         7sGVfcFhoJA26QZyO4r858BOCA3FvML/4j2NetT3MmToVzNC0aA6vTSKr2jXnvoAHeqS
         Mf3A==
X-Forwarded-Encrypted: i=1; AL+hErGA+RrRoe5zKaTxHrKlFjsfX6N1b6QryfCyNB+0c1Xkq0TRdDG+mwX1Bo+V5ni073e/EI9IZSzc2c4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zroF2d2EIPbSXLNkv4HRFlEDOpQSLL8BggddeI2zCYE8kCHy0
	SuJV3yKCQLNuwbVp0TCBMgwrBy1qQJr2MZjR+7DHNCkiXSgr6Jardou9
X-Gm-Gg: AZFdTZd8016aK2lODLrjEJ0wqmSaYyLtFSlRZ/l8U7Uzuj7Xgbucd/+y+aTLX4tiYkX
	orEZS7agCFzN7lvV4tCpPvF31tXEBrD8+Onn/toD9bL7AxFAVC4Hew1oIKYxK7UdkrhB+xnGiHL
	gJGiwz2VxrITpa6kW8ezZIXrYt+wVJwpjVdmF8t3YXuwGe0FJg7VCxy5c/YHcf455GzySeT8AfN
	Qbx79rmgzICNFuP/H+JlS/4XQsKIQQ1pyqeU2ixQAOFe0suiQagX0zI9SM+6F07MFWhNs0Xm0Kw
	uSkmqrpltKjVxqD6P502Nm5zEl7E0b8AneoewTGfy0nWUIb6DQWP/45bSoAMRqbetGdHUIiztuE
	llWCJmq6n9d82fVXH5b/MjzHHHV1dQQB7NmZKKLB56EWlLQikrPHJ1LHJ9GpdAQPbp/EhweAjix
	hydQzAGus57OIqiIdWRVq5j5P1MY97v84fcIzQIXc01z+AUa4nopvhHNKke0PQXkO9BoMV1iDUs
	BNssWg5cUJG7mLz7nh12W0i1W0sWapBare0qckmpE6Z98PPd4aVhazJgbvx3iViezqH6gU0xzOQ
	nlQZs/QJUxLL/xN/RlczeTg0wDL7JiHnsTbXgq4lhf4ZDPSiezV80mGBoxTv33EZ14vcQWor1AK
	3ZFKUEwvfphGOiSA2QFBF7phBa6paERHFWaC+44RqBgHlgW5+vUo74epjoQavR7jGxPLqdoqSZN
	0eO1dIp9PtW3lExSd5XiHn/qZNyYLdazioYiUgPr10aMUTyoUAvmmiet/xachkiw4=
X-Received: by 2002:a05:7022:b056:20b0:1b5:d171:ef99 with SMTP id a92af1059eb24-1b621b7b828mr1993588c88.27.1797121998947;
        Sat, 12 Dec 2026 16:33:18 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.237])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622123a51sm11449084c88.3.2026.12.12.16.33.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 16:33:18 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Jonathan Cameron <jic23@kernel.org>,
	linux-iio@vger.kernel.org,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Daniel Lezcano <daniel.lezcano@linaro.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: adc: nxp-sar-adc: init completion before request_irq()
Date: Sun, 13 Dec 2026 06:03:11 +0530
Message-ID: <20261213003312.225414-1-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212034917.2884217-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212034917.2884217-1-yuanfuxie@stu.pku.edu.cn>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, Dec 12, 2026 at 11:49:16AM +0800, Yuanfu Xie wrote:
> +	init_completion(&info->completion);
> +
>  	ret = devm_request_irq(dev, irq, nxp_sar_adc_isr, 0, dev_name(dev),
>  			       indio_dev);

The IRQ is also requested before devm_clk_get_enabled(), so in the same
window the handler can read the ISR register with the clock off.

Wouldn't it be simpler to request the IRQ after the clock is enabled,
and put init_completion() next to spin_lock_init()? That covers both.

Also, please cut the commit message down to a few lines.

Thanks,
Arnav

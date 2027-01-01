Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798847112;
	b=wav9AYRIsTJ9/YzX12tA77/3LCu676SuY/Ojz655AEKKWsk0Th1oO7uBJRsEFgwJ8HBa
	 KPBAubN7qRAnCc3nr7MsfZTlkExZok+tLsmX4mM7NG9nzUd6ujuOMc/yj159pigC1XaV3
	 EKXSwClz1J4ebC8HZCU6FhpahrNWoN1if0hCpSNtNG7k6qTCYqBGZR8nDY18N5XG63uAu
	 mJH9QoOywLw47Ap9j7Mf3ZomHrI8ejhD2dVr0qi2k2NEQYhdM++LbQOWYcxeWJZlCS8ek
	 dVnA/YCwqq3ERAJQn2D4eaKeEH1JmLtN2aLYNExHdBQwNYEGZ4MTqGgOoucRBlU+rlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798847112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7Fo4a6rG7RDXpoCgfWhjbnJFQ0aX5F+hs4EHoXbNsMM=;
	b=D6PrBVd0nKfQOdGiKxZF+ZQ0KdFr9Q1DlwiQOwLit1dqyLyy0eYrTOPB3N11cLMRQ8ko
	 VfntOqoi8gO7YGFJ9b789DJhmMdVXfzZdueMYZ0o8SsU6EAg77PMmYpGANKIGWrfeazIP
	 iGG9+RpdOLICAd2FHX42qUUqdEOobP8nBJ4SmIgKZ4E+zARj4Gw97ZYJ2KJvwc1aWAeMb
	 ukMoTCpwXXKjpozs+woteYZZOwtT5J0C98a+N4RxWjE3Emr/SulZiipqtG0cyVx57Mb8Z
	 wFAa35w4QFv0ELqQsX/F7Fn6aJGIR+jn+mvm18l0wj1oTFcDV6m2dGMt68z3V3hUviA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pHtf5Gtc;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4218606A683
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 23:45:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4218606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pHtf5Gtc
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8f27d31fc4cso5804668b3a.0
        for <linux-iio@vger.kernel.org>; Fri, 01 Jan 2027 15:45:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798847111; x=1799451911; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Fo4a6rG7RDXpoCgfWhjbnJFQ0aX5F+hs4EHoXbNsMM=;
        b=pHtf5GtcDMeDXgQ0tFsaWfP69mivvY7jC329+sTvWs0zB8uxBY0l2AAzxu4W5UttTq
         +d+jmIhMUe4MAtJj1pDOMOr166YLHyfpsyqiKlaYliKcLxtMpOazDcr5aKSfi5xpsKmi
         tU06kLCguoOJ7l3r814Qj45hKwXyEvHJ5a3c0CRZ/oLXQD2PMyrRwa2d5P8q1UsbM/ld
         HLlGAGHvp8PPnII76cE5LVfdIIEs3WjroHJKIfexjQMvvoScFjktpGI5mAc0tW08v/OC
         pzr6OY3SAJJ/ztkrQxblj8EdpBI2G6Fdu9ngWY+feVen5qON93pCGbOSMl3UAl25fpY0
         MplQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798847111; x=1799451911;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7Fo4a6rG7RDXpoCgfWhjbnJFQ0aX5F+hs4EHoXbNsMM=;
        b=amX7OBKs09jrxbqAF4OJBXpt/S4r7U8cP0b0GxGvomZUJA6pGZJIi7TaDeYLyqfr2f
         gTQVkhRNQoWtIvM+PcEcjRJid9pCnyx8cwIznfkQQAL3tywLohxC1pRfoQ+tpPPdIVAC
         QupuirIqZH0NoxzZIzM5ok2CMV9AKqLEflPsdHqrk+uUpBNYNqPhm0RgHNcVAnMH28Jt
         IXg94Hm/vic1j722w+EOGtX/IDpKh7FR92uN9Hcv8dv9jqUGjlYF5hZsnOC68DlzW3e1
         Kz/QJqf0s3uPEs9FJkb/RoQM/ApomhHw6Q8WzT7jwEzvbEqAd80RvOFhbMcz6JHn6fLy
         1fPA==
X-Forwarded-Encrypted: i=1; AL+hErFV1kplmSLdZuftzpwXvWEuiI6CVPBeZze72vadKCJVR3pWrbgbwssKReHuXMa+4ze4uUEtPNgo8qI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjcyg0fxcl7mMZ0wtSfaylwDaF5dDXrdRlcv64kYrgrhBrgAGc
	sbM4omNj9obsKcq0PdZDyoUyQzGPqHdaa++ynfNbD02QCdG11ZsLCrZO
X-Gm-Gg: AZFdTZc5+7EP9WO3gChvbjuFuQr+8vsPySDR9l/6IMc4voJZz1C4Ssi8uptdzIi0Hhe
	wupu7Sq4EdaPdHuiUoyBKXnC3yjOsdrUzE0pQpvXhMGUWPvi5vLRuP4mmKWxcqtXE1xO60d7LJs
	TFk0CHPI0gOuxEZ2G2JNFicL537DD14UT0n6Zaa7n9VP6MvYH27VHtnziv8aUQfOntO3I9ciltd
	DG5ONjFV3CgQg/EyGUq7Ju0wzrCbCv0Q3ufuHGawQM+g98T6/RpGNTwQV9mpb9QKo5Fc+ZnCDbm
	9I0eBcN+OHXMb5X27ewNM2aiPxdxeSJM6BcLh65RzwOVcPsIK07tsFyOksgUp7Fij9s18yFUmu8
	cBNSjzGCELKQp11seqsgcsZvJ62bQcvyMKOu9N6TImfQKI/538OBq3/EkMnmppaytzJyr1ZMzem
	15ug7mkYZ6aegQMjoC+qwBEkxEaoFCifmfa/D+1EvgRjQCvt694ux9IxB1XWOE7v8DjPLCEJ78p
	YW4P0kjhHpjdDSdfi2qBJdZW9HmA92g0jn7cTCaLKxJhOEQepxK3JkcTGYZyHmdvFhL3Jc0h+oV
	TPXiKSAXRzXnfc/7vVgxdqrkPti4Qcwk/h/m49hRJHuCFgxXPruwQa/zbJ4NCu4gTU+bE9ZBHGQ
	+QWYFU6x9+V8fOpfx6QEhS13sfCXN+11Ir+adIp8571G+fD43cBq+8b/DOSRLYBLkOQg4qVEaoI
	wpFbizlpfCAYU9XAfYhkBBI1rDKcM/EmrREB9W
X-Received: by 2002:a05:6a00:1823:b0:89e:a661:ef5e with SMTP id d2e1a72fcca58-8f274e2697bmr26057592b3a.55.1798847110831;
        Fri, 01 Jan 2027 15:45:10 -0800 (PST)
Received: from DESKTOP-G3E0OSP.localdomain ([58.224.60.243])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24625346fsm29629121b3a.27.2027.01.01.15.45.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 15:45:10 -0800 (PST)
From: Jinseob Kim <kimjinseob88@gmail.com>
To: bayramgokdev@gmail.com
Cc: jic23@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	rmfrfs@gmail.com,
	carlos.song@nxp.com,
	Jianping.Shen@de.bosch.com,
	linux-iio@vger.kernel.org
Subject: Re: [PATCH v2 6/6] iio: imu: smi330: Report the scales in m/s^2 and rad/s
Date: Sat,  2 Jan 2027 08:44:27 +0900
Message-ID: <20270101234429.495-1-kimjinseob88@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101015632.1437-7-bayramgokdev@gmail.com>
References: <20270101015632.1437-1-bayramgokdev@gmail.com> <20270101015632.1437-7-bayramgokdev@gmail.com>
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

Hi Bayram,

> This changes the values user space reads from and writes to
> in_accel_scale and in_anglvel_scale.

All seven values agree with the sensitivities in tables 14 and 15.

One detail that might be worth mentioning in the commit message is
how to restore a saved range. For example, Bosch's IIO guide [1] uses
0.000244140 for +/-8 g. Multiplying that by 9.80665 and rounding to
nine decimal places gives 0.002394196, which still returns -EINVAL.
Applications can use the matching entry in in_accel_scale_available
(0.002394202 in this case).

While checking the write path, I also noticed a separate issue.
smi330_write_raw() passes only val2 to smi330_set_sensor_config(),
which searches both halves of each scale pair. Writing zero matches
the first integer part and selects range code 0. A nonzero integer
part is also ignored if the fractional part matches a valid scale.

I reproduced this with the extracted callbacks and mock registers
in userspace, both before and after this patch. I haven't tested on
hardware.

This predates your series. I'm planning to send a separate fix unless
you're already working on it.

Thanks,
Jinseob

[1] https://boschmemssolutions.github.io/iio/bosch_smi330_IIO.html#change-sensor-settings

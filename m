Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829013;
	b=MAUIBx8uM/z+PvCRNEvc8WV8ENiDevsuIMhrJ/Mzoy/pW6WVqF8/e+qvCEnIq1Q7F624
	 ET/xE99XGSsZ/+a7umNjLPA5h2utkQCcCtxZN5+LxKGUtU9VBcj69a/9xX3bx2ukhBSaY
	 2utDy6YzAG8mrtOpA8BBHCdHgap4Z5At6P/+dO4XwjwHoZog7NANXq0qJItVpyF4hODF8
	 oFasMnKnQxkvctjgpQvmE9fDN0VvZLClNjSFgxtlQFJnSPnCz7uGQAQG7D/e8yqj/sgpG
	 132wysRRvqP5oFUtjd7kEH/zB10YSAAqHp47SycY/l9mUbkIdcbQ6YYMYnYepm+geAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HmtuPQ0Pb+dcmA4AJBdwFkIZ0Xp1NzvxMK98GQyzecg=;
	b=X3ugdcaK860GYf0b6MLKesRFolfgjETzMWW/SHuiEseIIaxKaqpsaSW8lRb2s9kPLP43
	 w2kX41vl/t1g86Hm8W1bdyrGbf+MpLHuwgTOPp6Lh9UCvh6qSLu42vcjpsqrMVI8hhaBs
	 VMg2577bMawAs+2B8rrDg6V3wGsuKOca0sf9ountJZuv7IgcDiGjRyIUGUuw7kZLlDi7g
	 V7oLR4HCi5j6QH9VTwyM57J2JawIz3GvsQ5H7ri3SZTWkx5Q9raC6ygol1s+jXOhfZTNX
	 +0VY3xtuWfE+NWvVg+t02sfbKJWa0qi9nmOWtRPG8qFNgzuSF1viDtPyJAyem9wpGgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yo+Zl1vD;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECF7F606A31D
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 15:10:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECF7F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yo+Zl1vD
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38699cf08dfso1481928eec.1
        for <linux-iio@vger.kernel.org>; Wed, 09 Dec 2026 07:10:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796829012; x=1797433812; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HmtuPQ0Pb+dcmA4AJBdwFkIZ0Xp1NzvxMK98GQyzecg=;
        b=yo+Zl1vDaTk/JEEYwBzXCvrC9DZ8+2LQgMjGT+dhD72w3Apt3DiTSgRF02K2MPTbRn
         9zNQ2+wwkUO61jrMM6KssIsyCOSl9DCosFkZjtnAMqGcyLCJE4YtJ8EyMnJH/Gi9gyTq
         FwMbEQA7Pco/XZjnGFFRFRTtG8fERvi/C2hHddQ6vODvBmSZYuTNQDw1QCAhqsCWiCWT
         tR00V/ygyFwZIedz2+Bl0A7Cf6jDz4meeh8XGBaDaspGjMuj5I1Igbu8KXr0zUYIFzUk
         j8f3GGcFBjVwY4FeQyJzPs720cxQGg0UAI8zo3QrmD7SF2BE6J4V4LXcn170PF/kXcU0
         p2SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829012; x=1797433812;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HmtuPQ0Pb+dcmA4AJBdwFkIZ0Xp1NzvxMK98GQyzecg=;
        b=gNnucjX3jCDLclakD+luw8AaVBLi3VgiKBbdMObID0tFn1iorhDx3B33SIc+sv71OX
         4zL3WSTC5xHouZOPzkqRcXmVNjRbD5s/awfzomQh05lKNhQe6KmAHkiJXY092Fw3jPLt
         sHmyv4e6Ygt+MN5hPG1mad+PmSUopHC5mNSVKOFq1kQFb6hjtM012le7r3jFWDcEuQ4h
         95wFwdp+BAxelg/JR8v3QXYFSQf58CyLG9kGbYt6WVkls4OctcgCRWr6Q1dLbBnB/i2y
         sWxAEOAFfdqZUvEhsJhbSMlSU4EHwx/gs640Obfa3pcROjgHYZ2WjTIHw+FbWvnNSSqI
         G+eA==
X-Forwarded-Encrypted: i=1; AL+hErFHfVaReXnsbWzVNXqBW3gVIqWJeJSG77k6gsF1GIIml2l7cgv4/+LgIG7iCfSJ+vGHcudPupXS9Vk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFH+r2o82GiLkbjcNbxdtY4JBqfGQPhvl3sed9q9AiqiZr30tw6
	NNxIhLplv5OgZaV42TPCjnwn9ku+sd34jW34VSTc1dLn+d/iQAI9+GO/
X-Gm-Gg: AZFdTZf7tifgqcZDwHrTxrV9z/oaRP5Urrc8BPj0e4/fcKHHDb2v2HEG5fW6VaJDCe6
	ZsioviKOEPvSQWfvN8uNI0bxDOo2g+s//DxiUs2aaW8Gs1Yh6bKCFONB4PcvOh8njeDZT8osUZb
	NotrN/pzjfJw6fRRxNF8xxYvcMISIIClVNAxOqP9Qmwst09jNQXNTVI2outYdk4XeytTTAfENmL
	NzVc1m2zNdjWHwWMeo9t0PjkaWXJigZiWGWzeDVGKn6YLWhneh9wUWzgL70oYQmWY/eFqAJZDqP
	zBw7ShIVqlF2YLLkmlBZwWNlTAVIt55/478n2BIDW1CWrsIs0xNvRIbyqMh1kWBlmhvycEUzc2N
	GZQqX4vCYNpECLiov/t4pM32J0otENQcmffsqb9vq4gDkF5x1Sy4+PX3Z4rLOD6ac3d3ynrcyH/
	csaUZVWx+rVtWURa34P4AjDHfUSPA1f8CzsFMcveA6VkxuHqCpvGGITmGH4sv+r+MnFK3+o1mDo
	LzokD8MgaH5bAUWlD1vM6vTnpAMKiYOrKgaXbLMlUSMQOgsThG/PliATVPahNqiU6JeT8qetcFT
	PtFc3DyHuHcp11FMh/VLiz4E/NQ+
X-Received: by 2002:a05:693c:88d5:20b0:386:a0d1:1b41 with SMTP id 5a478bee46e88-389bc3deab7mr2775375eec.34.1796829011846;
        Wed, 09 Dec 2026 07:10:11 -0800 (PST)
Received: from operator.. ([36.255.89.1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6bacesm10318161eec.13.2026.12.09.07.10.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:10:11 -0800 (PST)
From: Ashutosh Yadav <yadavxashutosh@gmail.com>
To: nikhilgtr@gmail.com
Cc: andy@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	dlechner@baylibre.com,
	jic23@kernel.org,
	krzk+dt@kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	nuno.sa@analog.com,
	robh@kernel.org,
	u.kleine-koenig@baylibre.com
Subject: Re: [PATCH v4 0/2] iio: magnetometer: add support for Melexis MLX90393
Date: Wed,  9 Dec 2026 20:39:58 +0530
Message-ID: <20261209150958.21237-1-yadavxashutosh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20260627095519.8377-1-nikhilgtr@gmail.com>
References: <20260627095519.8377-1-nikhilgtr@gmail.com>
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

Hi Nikhil,

I am interested in working on support for the MLX90393. Could you please
share the current status of this series? Is a newer revision planned, or
has it already been queued for merging?

If you are no longer working on it, I would be happy to continue the
series and address the remaining review comments. After the core and I2C
support are settled, I am also interested in adding SPI support as a
separate follow-up series.

Thanks,
Ashutosh Yadav

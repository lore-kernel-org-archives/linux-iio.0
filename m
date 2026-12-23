Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015909;
	b=AmPzcyQWDBvbG/ycuFLVd88fY2cOIEB1si2WnuUpfoERPp5jPNtz2DZhPlQOn0/nbcA1
	 Sv3Z1GORa8riE7HlVmG1OtYxSKukuDj7UukhF+y+LvaMwa78aUdJv75LtYqvbmmHovpWs
	 OcMmnSjz6UtDJxQEBU2Ds8s9Kv5AZzNRNHP5gt+AKy6oQgmlGZGwoKhusFPHdPcRy0Ags
	 KwFlDWMc2YP2rKkIIT0wgb+ucsMm2HeYVQLhTBZii4WEJVZFJdkN4r2luX0eMVEKMVigk
	 xMw7ppI5lv7ozr7feA4XqzE/YT0XPxlWLZ+R8phzENVitz7U1Z3hWXKgp1S7XSxx1Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=14FvWC+q8Bg8FTR01jNy4X1mr8xhjEvvU72ryzrgZfk=;
	b=fira1/VLdmt9KQXzxm/F2HgxHa0NAAX50B+2yCvu8Ri9GCnwsdqResity/knzDkrGSgo
	 cyzNOtxOVNp22EQrG7Q29p/ZL7JCbPHASKj7SoRcY9rZKKUDe9oavDIl2KKEXO9s6cNi7
	 W8TrjHp2eyOy20ATMW9byYWY6jw8NtpeeQdJl9fpbyiKjhZAtktt9Ngx8H3SPqc4eM4X3
	 evqhTPGzulwk+VgXgc5P7IDEayycWrqssByAV7Opcgl6CKXgdxRU1xaoaj6vcQxV5ybEw
	 1pSrwm82KQy4SXy41Fiw0UDDZn0y8yNjSXGtNeP4InrypRwOhqcN8fL+I4Rj3p50uDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZS7gnSN;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCDB4606A31A
	for <linux-iio@vger.kernel.org>; Wed, 23 Dec 2026 08:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCDB4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZS7gnSN
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efa69d4cc1so1097044f8f.0
        for <linux-iio@vger.kernel.org>; Wed, 23 Dec 2026 00:51:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798015907; x=1798620707; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=14FvWC+q8Bg8FTR01jNy4X1mr8xhjEvvU72ryzrgZfk=;
        b=EZS7gnSNzRpvrOqUjYh5kXFWXsPn93g9fTQt8IW0lZZ8Ixh0/l4ldGt/CPaiV6huiT
         GGa2Oocpov32PcZR2VcZMI8iHKNuKcQd1WM463BdSWC+dBN7hDLaXBnsp1/+QotLKBSt
         YZIwG7dAbIED4ljOVRC4Mh2GtI/jvJDWGVJffqRwUnDAEnhA7SS4c4mlNLeiJPTzsw8d
         Ntbd2OqEw6dt+3+ntDapf9q4GpuQEJjdvAHXWueYWK7lMgUq85VjS0VhQ6b2nwhOFuGG
         IoVQeKYSqGvAmKuVr+eknCl7IR0dqeWxoPMPvS0RmQuYvyLFOEAgByIISRCpUiBiv5rV
         hpqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798015907; x=1798620707;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=14FvWC+q8Bg8FTR01jNy4X1mr8xhjEvvU72ryzrgZfk=;
        b=euB8U3f0oYI1wGsSmuorfpBnOzFGvXGgydRnGf6Ybg1BfXeo/tSnIcI4ZdK9AEEOOy
         NcsS+CscLVVCzLvvLRfJWxC1JEFaIUHvQnGUGM1C7IM8Wgc1p95P5M+QJUjCy+o+ghdl
         P5A7gZ6yTeX2DjA3FUlkiZJ3V77/oYP/pn10h91hRqA5E52j7tCHSBYG3uZGJ7vpPsYQ
         jP6xL2f4gLiH43YgzV2CaOV8Hp/qxsufRmxoS8C3BcN1oLRUSm6fZBEuOB7qGNdkDlmS
         3qwwFNt6qsdIMcFlOxSi34Os6RjWWreCzJN1MypwAlUh9VaIVh4zhqfH7FXsoPm/CEyK
         8ezg==
X-Forwarded-Encrypted: i=1; AL+hErH4oMarzAQDBOR7flZrtcIkT9gi0ys98As4BxnEUfofhaKC9V5jqNH+Zn90LP5jBOIrZQ2apgQwDCs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeGnCjr39/wHKJJqWZoLLRYBOWIg5tn5zR6bva4forqvNaTpDK
	QbxHKuv6fVjZjfeSAVt/U1dF6qLgHAH5yJ9Sw/RLW2B3FOvPx9HDvJ4g
X-Gm-Gg: AZFdTZcuSFEToadNUYN+EupGMscrGY91zc39WPLH92LA/84ec7rm/u2IWER0MHa/wBh
	DCRJxHdmyMg+syfBUFYbbTcwuSH7Id7ulIAek94GIuBEEhpFPU/RyU+Fd/MCWRN5SlhFSXQcQN8
	UuU75bzgSX7pGsEARkI6hXLk3suN2ZtLAdVmrY/Y+a1i+lRHRRMfMAdAGrnGvKPSUUmo8wUbRT3
	DXE2NG7oHSSH+RxRTEjiKNMSi776gBc6vqugr+sR5nCtHleT8HhPqOXp6/oT8sRLoRsbXo/Lbso
	MOCT/IYNAxhQA7twzBZdLJWLMQDrcl9oWvVrv0wJo5slZU0xniEka2RtTkE7+RUh9PbRh8CtEvO
	qgeBzIJ35ZemuPHmsimNzgx0TyN7BWWnWT/318Mm2d7ZuJBj2nJ8Im12eHRhrFvs7QakOzSC0Jm
	XzPxApidllNbqRtKxPJFN8MLOXgt/+uR6QP+4uoDMTzBXGNcF8/W6GkyNPiI66N2lKhYjqZyur+
	ve96hmqalGWqG6J8HNWT44Z/CBtKWbFDHjW8tbwjAOkSM68x7b83VcZ3BtogGJi39qdfNNEY4Kw
	ySGRfIDIGT9LjCcF7pIg+rBHftUBjeZOmfNrJc4QR3E=
X-Received: by 2002:a05:6000:2510:b0:48e:60a7:e0bd with SMTP id ffacd0b85a97d-4f00dc0adc8mr9708236f8f.17.1798015907263;
        Wed, 23 Dec 2026 00:51:47 -0800 (PST)
Received: from mbp16 ([79.112.76.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea1423fsm4467887f8f.0.2026.12.23.00.51.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:51:46 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: jic23@kernel.org
Cc: srinivas.pandruvada@linux.intel.com,
	jikos@kernel.org,
	bentiss@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] iio: hid-sensors: Apply the unit exponent to the report interval
Date: Wed, 23 Dec 2026 09:51:41 +0100
Message-ID: <20261223085141.22655-1-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222173820.31f6c0cb@jic23-hlaptop>
References: <20261222094123.30757-1-igallaecus@gmail.com> <20261222094123.30757-3-igallaecus@gmail.com> <20261222173820.31f6c0cb@jic23-hlaptop>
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

On Tue, 22 Dec 2026 17:38:20 +0000, Jonathan Cameron wrote:
> Also sashiko failed to apply this. Probably a base issue or missing
> dependencies.

It's the base. The series is on top of fixes-togreg, because this patch
touches the code added by "iio: hid-sensors: Limit the poll interval when
powering on". I'll use --base in v2 so that the tools can see it.

> I think can just do
>
> 	return min(msecs, S32_MAX); as positive constant and a u64 as inputs.
>
> Generally we try to avoid forcing types for these as they often end up
> wrong.

Yes, I'll change it in v2.

Regards,
Ignacio

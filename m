Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797131615;
	b=TVMAqmcrDrqUaYlFYFEV1sVs+aTlRj7VNDtNKfEAGYLWrOauH4R725elXDuuigWamE4U
	 VFeoKe9X7pHKUF/mEtV2CU9iBwcOb4m7FZ+WcczO1aqVfNwK1jntm3vgf3vjVWJq+oUaz
	 Zvx83LjcVdD8ZLPm+LrgO+IpU5wkQdPI8z77V1ES0Olw8uqK3qF0e46ZCo/yc8yzshjpL
	 E3zNBOhGKh1Qa2BaqKeJrmqMXXo4l/rtmR5w2p527Wt0WWdh+YzoHZ4cKl+CGu+M4Qxx7
	 wDCZu2cr/oWPSiXjU1/Cz0r0zzJT8ZBWwTnUtyyNeuFWJAfs+pvFVYWOjCuMbaw6qyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797131615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1gCMsCqa7ZE5hJlV4U+M1BnM3QPxIfxc66aFuvuzpxo=;
	b=DyTvyJ3vhf2MBQjdCo5vR/JOWsNBCKScphoIY4KQ0zS12qNwOWM2f/NHNp1vZpyLHzmW
	 XZDviSoZ5rQ0HYnn2+WQv/83Ui/db4sMYKpFnCWdQ4C91bq7BE5D3LqOdILx3PV6bFZAL
	 ssHL8wD2Af91EiLYrU9pvIXyyfWJi7Jo5tzJcz/sIle5TRtPJlcMbxnjbNi+JvR7EyYZK
	 hP4VsNzLgz4DAJ5g20d8jn52wZyAZfJjFCZNd1WPZ/S0tPN3fFmZFFpsktmlRTdaNmWMi
	 p+0YJxTC11gGaFEj13jB+VVjSs5VZKgbkWa++YeBz42TgsKrxU0Cwo71rp9XqgFco/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pi1onfsB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD597606A31D
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 03:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD597606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pi1onfsB
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso3008794a12.2
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 19:13:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797131613; cv=none;
        d=google.com; s=arc-20260327;
        b=pZP6DhfLfAiHqBgo+ia+NaS/OMwQIcdVyxBDL4++4M/UNGfybSKE99qYoAVwvSvFHj
         MhlIiePJ3BdbiKI9+r05eEA4g8lUG8Do7aOF6YfuOh+25sle4TYfM4qT/FjnLpZeGQxx
         jp23DT7fb1bnQsgluwnxGM+PKju+r+bl7oFtKAW1FZIk75Ehy9S+4pkFGpZSFYWu1+Za
         itlR8YeLA4oVcg4bQ4oeZxpX4TmVoeQ37CJiVejwPuNR+GhXSJwBTtlznC+E3oCthX/3
         JoKGmpaSxGNaYSqcSNzd9Uo2B5g9Ier2C/Ba3fvJU/HRKV+f0sfxj2tJG4XEoBv2vLE9
         KVrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1gCMsCqa7ZE5hJlV4U+M1BnM3QPxIfxc66aFuvuzpxo=;
        fh=MAlH0DSUmX8IZ179m5yAPGNbMop9VHhDzdRUs/ytobc=;
        b=IYc6zJFwQ+II3Ul+eW8t4lZKwedYjwF6hlVqiU4cZy2ob9WSdsf2YYCdf8rJ8QfJOZ
         ixrA2LVzIpBFCw5edmcTZL94DyeQ/eUQnRmATTIgUVKrnVxWJuB5uDxx9RIcXBBD/uzF
         OCo55140EGpUWKg8x5vUzT9/S0q4VaH/GzXG/4dwyIHcv8QReCJwL0o3d74py7XC9y1y
         1Daq/Cv8KBcAoKOAUHsR3TfDZz+fpkEUAwyZYUpxxR8tjHwhy9mqVHiqIb6WL7m/2DJ8
         a9zAMPCw8yYlmZ+L9at+lX/HkYAcq8YY78n8wTyUvC6a8h8MTtoGsIcTPqRsM5OQ6dJ8
         X6iw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797131613; x=1797736413; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1gCMsCqa7ZE5hJlV4U+M1BnM3QPxIfxc66aFuvuzpxo=;
        b=pi1onfsB48YwqmTXqKbTIUayd+Z1qs3wcklfrA5WexveMXjuC20iyl3DICfrcaUpZ6
         ySZPMZDRAcXqQyr7dlNndgHdCXWIG83nyJvZ8iGP+DAslQGiyaIQnzPxY6cByVTEb28n
         MuMyq6ssYbDk09XmxvZ04OepM53XSUuV3hPkKiaDIpJ5bCt/SDTKz84frd02aeD9/DNt
         WKZDFeiwW4jBH137IgfM+4KSPCJE/iXwthpQj5+mQ33Zi1mmPml7QGpSpp79wK3AXK6K
         51WEfsPxuESOeR2eugzNhJvzH8S8HqSwuVSZ3Kap7TohMqDLEeycj/cW4E06B7IJOpxH
         njXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797131613; x=1797736413;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1gCMsCqa7ZE5hJlV4U+M1BnM3QPxIfxc66aFuvuzpxo=;
        b=QzOlAfXEMlKEDkMTJC7j29ZXWjFE7S1u7cIg6vHhXPQ5BmM7ssxmTLptnrZh8SOunH
         utc3Y6ObUaRR3McEeUvV9Sb0G0qnaaj2ldl0DiyMz0JtNq4B1M1JJtJBcJOylvlmXWA7
         2n7TTMac65ysMWsz74nFcZttC7pX1ShLFdvL5tM5lhNILjSsoyY7NCm5kW0PpnmegolF
         SME9iT1QWBMT0yJldfqfE8pEI9XDxIeV0t5YSRD/3VtCGrWvViRCgj7JkPCNCFblaxuo
         zq5dvVgqZm5Y0N7pEh7egK3pEznWG36usd9RF0s1pOZcmhSd5M6S1K7bpd77D+Hcv2Nq
         bagQ==
X-Forwarded-Encrypted: i=1; AL+hErFpkVnc2ZT3Zv+XOS3LFMuc8QSfHrXgafGs3PEb6lsQtd3fzTl5wqmmOEuyu4fUVoUNGG6bVvSZLoU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWfYwzsHIMWc+eX212kz/lnBC+AdX8GfidVCOIVKXuLBlSN9uH
	tFSUe8T3wl16tV5Q24vIC+24Zqf+7YwJ8gPGZ/DcHKxk+kHJMPKfn5X74jssfRFwrBEIN5GTk2K
	SvyVTeA95ysHYsIExAQKZAWuUHqpN1NU=
X-Gm-Gg: AZFdTZeJSO/S9Yxs6CBD9dztvVL/gJFX8P49/SV1ZX+hNfk6Ij24ZlFZmISA1zd0gnq
	eHDqJXbEWfTa+aRcXR9f942QIo4Gu3r6qRovqOPoMOU+tNBesGWnfWU1FArr4y3dwJMlfNJc2fa
	dafRwrWqTEDj4RzGAI+RBr9vojIWrEQV5ukWaRsBhI1jNFslb2NtDSwcaeEzqhf949CQS4szRLe
	psUXR5JutGZTTHfoL+qeuJgBboJKOMNKDy1MIobIuhkJ2QKgDpqM2zsl843xwb3UVcPIL/vvk79
	uXZ3ZbTM4jRrGGMR37jwTudDEwmm/xIm7VO7owz1C2xGoMMLvX0FJ8ZWCxp9qj42ztvTL6x0IAc
	rl0ozGexHwc8ZDXUxjmq+fpOsB2CO7ePIK+uzwDoCgNpjpqR2xllKTwQhzqfjhtM/p+0xFJE7WV
	CbXhhAeCheY67W13uRiFwgCs+XYU1FddEj9foASsnLpshr6FEZnQ==
X-Received: by 2002:a05:6402:1cc1:b0:6c2:c809:2a80 with SMTP id
 4fb4d7f45d1cf-6c36d6e5f57mr1331170a12.32.1797131612979; Sat, 12 Dec 2026
 19:13:32 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAMrKeeFGzOZnVgH6EvrBSFUgwcjNE6RYBHc2SCjAs=Sct2o9dA@mail.gmail.com>
 <ax27CCBcKYm_1Sfo@ashevche-desk.local>
In-Reply-To: <ax27CCBcKYm_1Sfo@ashevche-desk.local>
From: Carson White <carsonwhite060@gmail.com>
Date: Sun, 13 Dec 2026 12:13:22 +0900
X-Gm-Features: Aa3M54qapAkyNIdROYG3MfLb8WwrLRhwV9D8gUr8F2k_e4C6pfwxRpvborw3hOA
Message-ID: <CAMrKeeEeviOawbAewT5yj=H=8xi7kXctGj3dJdw3dh3rhKx_yw@mail.gmail.com>
Subject: Re: [PATCH v2] iio: afe: rescale: Fix offsets for negative
 fixed-point scales
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: peda@lysator.liu.se, jic23@kernel.org, linux-iio@vger.kernel.org, 
	dlechner@baylibre.com, nuno.sa@analog.com, liambeguin@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Andy,

> In the email header your name is capitalised. You need to configure
> your tools.

I've made the author and sender names match. I also missed the
sign-off in v2, and the mail client damaged the diff. I'll check the
received messages with git am before resubmitting.

> Why did you remove the invalid input?

I removed it because I'd used it as a valid representation of -1.5
in v1. I should have kept it as a separate negative test.

I couldn't find an existing offset test for this sign combination.
I've kept (-1, 500000) and (-1, 500000000) as the valid regression
cases. A separate test now covers (1, -500000) in micro units and
(1, -500000000) in nano units.

The old offset calculation treats both invalid pairs as +0.5.
My draft returns -EINVAL for these offset reads. The scale read
path currently treats either negative part as a negative scale,
and I've left that path alone. Does -EINVAL for the offset read
make sense to you?

Thanks,
Carson

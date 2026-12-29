Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.134
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798515062;
	b=PwuIk47rku9BDk+iE6iSE1rw71+PnKEXlxJCBAuK9vyJpc4JE1UaTGylgJwaKpo0kxgm
	 3Trg+tVtlddN02JnZmZiVcAy3XbWgBGozt8j7yBZcYIDsT9RlcNVjdh9H/QeV+jy9dTG4
	 DXmX6MZvnkwXlI6E4ZhlR209GQcGUbhkrC87KaYTRhKYgh0XtR6hHyse7uo3B7WsMbRvO
	 hlUHf8oYoYVgI1cS/y2jVZ2HGYwyUZQLoEMxCS0nfdbEmYRiO8zk3LrVWSkPZsTLac4Wx
	 s2mfOXYeHF2yPvITzAglyIULsM1hna2BxNlhox/Yu2MK/AN58gDikkGSCJ+XIZSRmqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798515062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=JI0a3u52w23tLPYByH09HFUCItLZD+hqEJ3fQdJDj3I=;
	b=kJ2bjFd0TTTPkvbCqdbp4YDPYsX1ZtbIVTO9wKt+e607b8MT1PGKwwuibLyWrckAkUKU
	 gEa7sfMqheLOxax6yTemrWbR1XUz99nGgslrXFoEjKHrBpwYtUZHMnHiugAsDxnccX+wM
	 LIzQzS6fh50f+cWeK/P5dQF/MLO98qHvm981NU+0/VLOGqH77UFtdnYtbqyAadFfHxBHI
	 tU0f5hGD00KApqVFuNkthpiH2mNRGnr+BBbT+F3BWoKtyNvK1y6dehE0CFot2X8uTZgiN
	 bG6xXMSI8VqmQhPcvOafuE2toVr7GhjB8hCDh4YqxIC2KiM8QWNY5FOdu+kKYplxX/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DsXJK5We;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.134
Received: from mail-yx2-f6.google.com (mail-yx2-f6.google.com [74.125.224.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB8D606A683
	for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 03:31:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBB8D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DsXJK5We
Received: by mail-yx2-f6.google.com with SMTP id 00721157ae682-8b35e6f613dso16583317b3.1
        for <linux-iio@vger.kernel.org>; Mon, 28 Dec 2026 19:31:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798515061; cv=none;
        d=google.com; s=arc-20260327;
        b=alsG9HV2JWEaYvvC2R2KUCx3FADrUzrNKpnF6Z8mb5YfE+WRMmjNIhcUWBx49KIoH3
         xCcuBymJ1Xq2p1HCU0/RJUds9I224RJicE6VRuZUlwIdpFrR0ei5Ngu6ZRhXKSTAAwla
         J4dGGm54FHRRHH/VF6181nAYHDr3TvOfTrMr3LnrO2QU67c0jFEhNK26jeEQVIL2Co8u
         56kubzns+re2G6+gJAKI4JsYLKP/hAERuLX78UXpHq/Ogfa1CQfBXZgaqFmSf+qbxaeO
         Q2mcl/rHnA6PhCDfSRBRQ67ISy7cHAu8QDdF7n8R0l3i/j+xaGNWV/XfA4qObiE+UB+E
         r4Ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JI0a3u52w23tLPYByH09HFUCItLZD+hqEJ3fQdJDj3I=;
        fh=gELmWc3eVerrkV6oMlgi0Juvd9VoNab4QDuxg2MWvjY=;
        b=WEfCGAmk3sRzvU2XsNFOO2oFf76Wvbd1Bo8tMsz+7/ANVmYMBpXV3BEcEtQpSVym5C
         Ym2KDbeV30zSMEhI12sL7EjU7uNFsSZkc9vTyNHsvAflQ5g6Cr1R+g+yZ3o4YT+Cr2Cf
         qdF6qX2SXRDBSVVnwe7mJt5UR6uvGFhLQCiTAo0BCmHAt9EQwM8LtkaRoPtCBO6JYZDg
         LH5UZMVD6AMzxI5oBjzvM4yIvbd4i8vaTjocqFNDUdXpmTNhtImcNavyh55OHIjtnhir
         4RHd3Sr0zBcg1RIteV+yuTON8GkJ1twH5/4iGSmzf9rNPocZyRj9+Fa6mEi9ISCw/Z1e
         232w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798515061; x=1799119861; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JI0a3u52w23tLPYByH09HFUCItLZD+hqEJ3fQdJDj3I=;
        b=DsXJK5WeBDYRJlFq9FAhYj0QfdbMkqg5laqyOGvEt1iJj82siccImByYRKJ3rojE7T
         YC85BVDLq3UYASLAXO/L5LcceFoejBJ+NjnRnFSzEobvWErlFYHnqC1nv+X6Is6ru+IJ
         sgIenYb0XwcCwUfemfYAgrtOv8exW8J0dz9TWCyN+19zKDwMoa4YIFth3BWtvvJGSBUO
         IzEOrTW9Wp+u5szoMUZ2syUxuWbKtdDsJ+YNTEXK/Yh3412n5DBbGtI+Ti+Rymv8tt3u
         RzT5IUzv+FagTrH9i5zyCLxsVon4W2dr0GKxKLCc/xV3RsGX+ENRC8y6ssxyNGxrL7GY
         calA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798515061; x=1799119861;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JI0a3u52w23tLPYByH09HFUCItLZD+hqEJ3fQdJDj3I=;
        b=jdUypIQuOPABlSXOi2skjItAHJm8mD47/wbUDdL5iBQIuam814aLQejW6uBzYwn5O8
         nV7ASXa5ZfNpYnzd2YPNzOp9EYtejlNWR0riQeok1Dvkj3zvbuhs70LHK6VhtMRqtwiH
         H9kjsSTZ89X9pCJL3W/rONU8a91xRP+8jDIXBjz/P4K3vkLM+WQtKBvo2dKJM5rKZS1x
         61tI5jg5HOtYQL1ZyhtQYjniwSEdhGX0A48rniEItbKcoDIPSIbL/tpqHkr8kxnq3gG3
         MBPnEvzAsL4R9AKRYjOh6o04vFuWkee651tD61/xI2vwi3p8SCFE6bNcWEh2m1YqPMnE
         bYrw==
X-Forwarded-Encrypted: i=1; AL+hErE59FdwzBd+Pkg7l2nJbs35cHm/8noMYVKnaSMfddofIV+7wj2DixbkHBhDToiK0rtzEBR4S4lBdxk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPuMFO3fxGYRazGGjmMHF5lADIiJzgpct5PW6+tRq9vo0ygFnC
	vmXx3RM9UOkuP7xgEh927kqxnqKGt586IKDM+OI8Tq7dC9g+0MnM+1XCblACJ5UbBYZrP9RH8EF
	YXhJ3OHD6s3sBiP98vUjsqlSjDLzb9JY=
X-Gm-Gg: AZFdTZeYrRj639usZzd/5PIr785lvs08wcnt1SIPJwZOZZPJjbHSGPpQy0OiYUh050Y
	gMQQPR78qycNqfCbXQcg77E2w9qflKs6XPhUTmowYKOshvk5Wx+AUBFEOyPGeRxd7k41DWlrDcB
	yTdcMdsERRTSCkEuN7bcutv+SKXwCW2Ev5iDb+qOFYLRUacbllg/L7gaB+OXVtxGzZxYzNfPSx/
	xdgEJqWufhnSbuxFqWUCNZLOU/rsZWpiYgyd1O0vHTRs+lirS58q9srcwg2CNBsqyoNMGfc/g92
	tBTlB7X2wDkzvh+ngwSM10f0MhWxY56cT0l9vwTXXzzfOyFyMQcXyX1KLqwFu43EpWhsg72QqXa
	07ND8wajRFyABkmAOpf8LvUsdcsARxOZR7MMy39EDozUl35xhB0Wz0s8/
X-Received: by 2002:a05:690c:c3a8:b0:8b7:e433:1a0 with SMTP id
 00721157ae682-8b9193003famr52087007b3.67.1798515060789; Mon, 28 Dec 2026
 19:31:00 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226-iio-ad5933-fix-camelcase-macros-v1-1-2f245a6a02c0@gmail.com>
 <20261228164421.4494e370@jic23-hlaptop>
In-Reply-To: <20261228164421.4494e370@jic23-hlaptop>
From: Ram Jhydell Balala <rjbalala.thefrontier@gmail.com>
Date: Tue, 29 Dec 2026 11:30:48 +0800
X-Gm-Features: Aa3M54pJx_8fH-B8GnFPB8RiX6kbmZwmYQybGspAPQmkGUMVjgQVX9cHJHyXq-A
Message-ID: <CAHS7tt0Zx05S3AsdQ8ZYx4RY+5Q4+GZewax91H4YSkKwff_=Cg@mail.gmail.com>
Subject: Re: [PATCH] staging: iio: impedance-analyzer: ad5933: Fix CamelCase
 macro names
To: Jonathan Cameron <jic23@kernel.org>
Cc: Ram Jhydell Balala via B4 Relay <devnull+rjbalala.thefrontier.gmail.com@kernel.org>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, 
	Andy Shevchenko <andy@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux@analog.com, 
	linux-iio@vger.kernel.org, linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

> Check the many many threads on the IIO list for why we intentionally use
> units with correct capitalization.
>
> These are not camel case.  MV is a 10^9 * mV

Thanks for the explanation, Jonathan.

I understand why preserving SI capitalization is intentional.
I'll keep this in mind if I go through similar identifiers.

Best regards,
Ram

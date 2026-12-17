Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507330;
	b=gr4iU2s8Iv50CS9DM+o0LhbJXLYL0o7GGDMPP8CVnG/S49dvA5+orG5fiDU+61PfudP7
	 hP5s0q1zEo7f1X8PyLbCbCTy9MHWAgZ0sUuPXxaWthLLNnbd8pzNAgoax1AALa55Eaw0L
	 NiALjF0vheQR9FCMsV8a34k54K0T4hyr9GnZ6lr3HMD6kZtPA9Jz5f62CLusmNivKRws7
	 /urVD9bCkLBurRbsXtyhlKfM/M3hy844dzAmYK0N43/LM+aQ9CzE+tc7ws6NwHfzjYTVk
	 MhfCm/ldN7E//nJD9uVaVkJnAAR085IPnnX8jLi6LYcN8Deo/iNpOQt9MIB3mgm4JVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507330;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lNT2Yh5jzMdAI0uZC9J3XVbuV1G6wLDdTdIkJPRbKkE=;
	b=ujVG/eyfakUg2WHLhH9K8Aayr9B9EYMcasGDdoLjrG8qXNosuZ0KvMTeAcGzvzdqd1a2
	 OAyuxEK5jmNWOBszyvG+aYeS+VAIXnSULCO2dh7ZgDGo7SSyOLDaq7rwuCKpQsAHQ7w/T
	 fbvPOUSLerejshmkD36P7qWzId6D+ntZA3oAgCR2P3jLuOb733y26Qyt8BT/usckCNtXk
	 ptCgsQLmoKtruSqegN0DMfAVXHqXwPh6Ueh67K83lxPWHx97OtVUKAJxecJIMNvkCWfRi
	 lgHAn85OXNZDNhmlN2DcogV1Eg2YortppsISg+X+eyfEJ4lbAS1UbqJzyXhc7XtmH2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLpfwto9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D419B606A329;
	Thu, 17 Dec 2026 11:35:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLpfwto9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0126D1F01564;
	Thu, 17 Dec 2026 11:35:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797507330;
	bh=lNT2Yh5jzMdAI0uZC9J3XVbuV1G6wLDdTdIkJPRbKkE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=fLpfwto9cvCUWLVoT8qwf42S1aIIpmg/xA685uqIUR/NXCApZWLTzUxczBye3xZc/
	 sd08oqEDY+JqzSGdQIE+x9NrfH7P+Ec/3b+/sOdXqzg6Ofj3osNiBe2ld8Wh/otmkj
	 7jsTHMGiyikdCgBQbV32guup0OLCMaFsNNuy/kEgq8CUB+19yjt9G45lkqPP+KJDDY
	 +2Mu9Bv4bd8Egve4yRRvbLVa1qPgPN4sG9quEGpik/1HwmVDt3haXHibPj1XEufznD
	 Q+xVguV0u94RmPn9vccYpHcfqNE0H3OlvX2mQq8SInr3k3l64C42uUs8q++7Z/ipqx
	 SQUpASVobPV6w==
Message-ID: <3ae6b477-44bd-48a2-a7e8-50351eed30dd@kernel.org>
Date: Thu, 17 Dec 2026 12:35:26 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH] documentation: iio: Add temperature scale
To: Matti Vaittinen <mazziesaccount@gmail.com>,
 Matti Vaittinen <matti.vaittinen@fi.rohmeurope.com>,
 Matti Vaittinen <matti.vaittinen@linux.dev>
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner
 <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <ec8e39723be806468f66b0b9c5ce2adb97d90715.1797318584.git.mazziesaccount@gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <ec8e39723be806468f66b0b9c5ce2adb97d90715.1797318584.git.mazziesaccount@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 15-Dec-26 8:11, Matti Vaittinen wrote:
> From: Matti Vaittinen <mazziesaccount@gmail.com>
> 
> While drafting some IIO guide, I noticed the scaling file for raw
> temperature values is not listed. This was a bit confusing and for a
> second I was thinking that I may have misunderstood something. It is
> reasonable to assume, that while I am unique, there may be others who
> are somewhat similar, and can thus end up having that second of
> confusion as well.
> 
> Prevent accumulating more confusing seconds and add the missing
> temperature scale file to the list of documented files.
> 
> Ps.
> I still have a nagging feeling that maybe there is a reason for omitting
> this file, and maybe I missed something. So second of confusion has
> already become a good minute of feeling unsure!

This should probably go under the ---.

Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts


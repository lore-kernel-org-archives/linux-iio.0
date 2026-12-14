Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239273;
	b=Wm5jqDnYVDDqZirQVpmKitz0dIAa6MP3y61TAL/CQhclT9anEWmUHIe1EotjwkRtQgbW
	 SQ3HNJsQnjBu6aZgCCnjDa6YDt5frlYxUXW/GYSwaQDzXu4iN7+ir+JaQ3Qng58Oa4iWX
	 AhfOT8W7o4l4d5dh/EsSxx4lrOZn82UdOyggGTR0t4i+BG987Ax2ZYxaMDCquiHSuhQuP
	 MUj72CP2cNykIXtkaMEzlc3v0t/RhF2fOgRW68nsrZdbZt6ekyGg+BnInk2VQk8NmvduT
	 3DOLC+csD2a3z8IDyCPl3xSBLfrq+fwEBDwAEV0MfS35ZHgGy1AjKL1oGN/1y+ZPDHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239273;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=115BiFZ83Rj1DaRnOH6Q6V6izzM1GYqVA3tWA3SMRf8=;
	b=iwMrnT+F8sGKEByxQ0F+XgY+2T3VXzwxUPzDOoXTRliey9SyRYD2k7EmUEaujtb/acdY
	 J85LvaUaZSgHBF8NldT3FqYQJ3d2vkJbq0lEQu1ocZORx/7GarGrqKllLMqcGjmESP/ny
	 geipYQmEg3c0O7Mk9SNXyVPbmWqP3TnTmACoaEXXoRxpX+zcgl5grRtVrhhLDo89MKgJY
	 SHwNMWyv00umcvLFBupQZ6TaTGJcEd7SjNcOqR2/DEY3qcmdELYNQi2Muyk6TxqegdcD6
	 Wi45JdwDXmowy1A4IYiZT6NSp4LA/kMobq5a4JBdJH7gwEdfVPVXbJBq2xwxTbSTtow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oEkt1Y8y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C08360A3809;
	Mon, 14 Dec 2026 09:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oEkt1Y8y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 992A31F01564;
	Mon, 14 Dec 2026 09:07:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239273;
	bh=115BiFZ83Rj1DaRnOH6Q6V6izzM1GYqVA3tWA3SMRf8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oEkt1Y8yXra+iot3vre//PESJ2toxBkbLQU2ljt/N8cuR/qsFBNWRaDvBZre6DdDU
	 34C9g9Mn2sVkngX1/aKwbnyPUzxyiIiV+o0RMOSSIMTAUHh9rAR+YNPTOLK8VEG+i3
	 vGTwbioZK3W9sN0mANbrPt8F3B6W3CkWDE1qtPPCHkdZ3G48QXj33TyAEy+gUSQ7Ru
	 T4DWcUVw2fXwFTHVq38Ro8eYDU3WVU+gT7z7ht5Sb+ba5UYvkAnUaaHrutKIoZs0zw
	 5oiHf9KszEBcqTJamqtBmR3TDoLDzHxSAg2DhzObY0DyZEuLJTsZITpuD3AoHG9t+t
	 iYf0mnzhf+z1w==
Date: Mon, 14 Dec 2026 10:07:50 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, linux-iio@vger.kernel.org, 
	Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, Haibo Chen <haibo.chen@nxp.com>, 
	Andy Shevchenko <andy@kernel.org>, imx@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH v3] iio: adc: vf610: fix completion initialization and
 calibration race
Message-ID: <20261214-upbeat-spicy-hamster-1188f8@quoll>
References: <20261213-b188-v2-v3-1-1a1887f93b3e@stu.pku.edu.cn>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261213-b188-v2-v3-1-1a1887f93b3e@stu.pku.edu.cn>


On Sun, 13 Dec 2026 16:21:36 +0800, Yuanfu Xie wrote:
> vf610_adc_probe() requests the interrupt before init_completion(), and
> vf610_adc_calibration() reinitializes the completion without quiescing
> the interrupt, so a stale interrupt can complete the calibration wait
> early.  Initialize the completion before request_irq(), and disable the
> interrupt, clear pending status and synchronize_irq() before
> reinitializing it.
> 
> Fixes: a775427632fd ("iio:adc:imx: add Freescale Vybrid vf610 adc driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Initialize the completion before request_irq() and quiesce the interrupt before reinitializing it for calibration.
> ---
>  drivers/iio/adc/vf610_adc.c | 16 ++++++++++++++--
>  1 file changed, 14 insertions(+), 2 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof





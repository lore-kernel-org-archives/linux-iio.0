Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797114702;
	b=BXhtzBdR9nfqZk+p+OB8L+AOWow9EsQE6mQxNr3bFFxLlteq0RvvNfJbqKTr7lq9AiV+
	 xu2E111Ek9Un8spacmPpAkmss2b9yX7/PXPm+tHLk+wj+dPbxy/oZBvFQeYEX4ET9T/Ci
	 BhFCGcF+MHj8Hw4nJWO5YIKKf/4rSQ3gw3Xqhvgf/yMld0n+dYnfl4AXZF45UYgvkCvYt
	 uhoi1S0gUA7WxW7AjX48Moo69CMEeJWOv7C4GFOlk6WetGlrI/2L/Al4Wp8GkSxT3GXga
	 +WYL8Gk+lB9rmyBhUq/j59P9sFs3kiuGLrnvIziA/WZPp1D/yxpk6+sF61gtnxyUipg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797114702;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VxaDLrpZs97ZdexKv23ebUuhbBOLTKHoptslhIdjWiY=;
	b=TKOHa6PxW2cAAd1DvOrnMGcz8sc2ld30kQdCu5XapZwX3CAYIFDadseSRN/Ok2CEa8TK
	 VQlZYiENrdwPiEksD1uGrQve/E5L1bpRDsfYsdFFdcyQStUSc0kZNFCh3icggjjHv0VyG
	 9/qqLC8hLrC91tW0dmGz85DYUiRBRicLf5XWvo5PGLKl4KdyNcs9EWMqylizflVWAF5Um
	 RQE0m3KO+FzGpPpoU9Wf8DuUNpSnG5CisFaPLLYaChBQWuOJ3cXhZxQQZ9ATjkm6MrtHL
	 G6kbf0qL2r1JMBduzIAUQatQd4jAUg4FxTeW1wjaEmWOCh2p1RAhE+/nEnWZCOXrkiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+LTPRiQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17E7E606A31A;
	Sat, 12 Dec 2026 22:31:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+LTPRiQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E5B61F00936;
	Sat, 12 Dec 2026 22:31:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797114701;
	bh=VxaDLrpZs97ZdexKv23ebUuhbBOLTKHoptslhIdjWiY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=R+LTPRiQOpCAOZ20ItB+QmQLs6PVTkcgen/TbLKuWBSfj84227++Wm8m4z2R0D5mE
	 q5UqP+JPRe6g9S6UKG5kB4PMp92H3UHTsy4N59bO6aTyTFwq8gLOYhIFeiinVI4Ygt
	 TLi6ldS93a580c0R4fIBSJxD1I8mgW48FzoDK68XzU9T3Kf7qPmrU9qMYMnGLt18jb
	 mIqa7NOOQefJQbable0ykGu7lwiDbvfnshiM7tSy7t78thUdxAKwSQjv032Wbkj0nC
	 HP36s9EsDZOPUPS18H+ffUa06InyxdPv4nGt+uLQd/qWRD1Z8TjDq6vM0Hneql8vr9
	 mVi519MAV6KNg==
Date: Sat, 12 Dec 2026 22:31:36 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Arnav Kapoor <kapoorarnav43@gmail.com>
Cc: Waqar Hameed <waqar.hameed@axis.com>, kernel@axis.com, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, Andy Shevchenko
 <andriy.shevchenko@intel.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: proximity: d3323aa: reject negative threshold
 values
Message-ID: <20261212223136.24df5308@jic23-hlaptop>
In-Reply-To: <20261212214426.20708-1-kapoorarnav43@gmail.com>
References: <20261212214426.20708-1-kapoorarnav43@gmail.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 13 Dec 2026 03:14:24 +0530
Arnav Kapoor <kapoorarnav43@gmail.com> wrote:

> d3323aa_set_threshold() only checks the upper bound of the threshold.
> A negative value passes the check and is then converted to the u8
> detect_thresh parameter of d3323aa_setup(), so writing -1 sets the
> threshold to 255 and writing -200 sets it to 56. The conversion is the
> same on 32-bit and 64-bit.
> 
> Return -EINVAL for negative values too.
> 
> Fixes: e3d455def515 ("iio: Add driver for Nicera D3-323-AA PIR sensor")
> Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
I mostly think of these as improving on user friendliness rather than
really fixing anything. 

With that in mind I'll take these what is currently the very slow
route and apply the to the testing branch of iio.git which will get
rebased on rc1 once available and ultimately go upstream in the 7.6 cycle.

Applied like that.
Thanks,

Jonathan

> ---
> Compile-tested only (W=1, checkpatch --strict clean); I don't have
> D3-323-AA hardware.
> 
>  drivers/iio/proximity/d3323aa.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/iio/proximity/d3323aa.c b/drivers/iio/proximity/d3323aa.c
> index 1f43c1fed342..b53e21779e6a 100644
> --- a/drivers/iio/proximity/d3323aa.c
> +++ b/drivers/iio/proximity/d3323aa.c
> @@ -541,7 +541,7 @@ static int d3323aa_set_threshold(struct iio_dev *indio_dev, const int val)
>  {
>  	struct d3323aa_data *data = iio_priv(indio_dev);
>  
> -	if (val > ((1 << D3323AA_THRESH_REG_NR_BITS) - 1))
> +	if (val < 0 || val > ((1 << D3323AA_THRESH_REG_NR_BITS) - 1))
>  		return -EINVAL;
>  
>  	return d3323aa_setup(indio_dev, data->lp_filter_freq_idx,
> 
> base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9


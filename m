Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383584;
	b=ZuQYlNAGM4AqUGApRr8ycXqgi+E12fFk3t5wNbDXHNjm322R7NQ1tqdBdiWowMr4iXrr
	 3Ijr2+xDzUAJezDlHP1+89Tj9cfBDVJ3R0WeqPm2tJLnBBo9SpZbBAKEweUMaFBdginYa
	 StS2eH0K9yFvgNEjjUJW6nOgcI5f+IX38KdLaVs5FfvcNQZ/qv+/RU4RTJCVADD03Kylc
	 SzDFbRmg2aDrsimBAasTBEFSDmMazVYWy4na0RINk+BmRNepNS4BFjUVlLbHg/zyHIo9w
	 GykQ/XDQw1SblxO0+/0ffRNNF2+8ZHzkiWSl3CL/4BNr1dEDSOUdb3a1YElJiF7Qrgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383584;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wb0mkftk34EGGcwUvAMaGyDXPzI3ZCjRIKzAD3iYVFc=;
	b=eRULtGarGG7n9CMZsqF/dclgxWwJuywqXkALGOcv/hARCAuaSohTrRNibjohqMrhmhUa
	 95lVKgWxcpD78EukIQ2kDCijVRqGYkYFw57NAwmthN7tc9jnGxekWfNZ+qZnFps66Tjke
	 c9T6KQP6PwDh6bGHdYW1Cn00VExzJvxuylRdABOp6uNHHpwd8DA+rwKl/TYYEf+pzffnl
	 SOCKkppDYzADCWEWBfHRqjo3HiDBAYp2nGa6a45XxvSOqFWXl9rPFkgoC3gv9LtZfQNfQ
	 7xFD/KVCIAjl3f88DvjIr8I+r5gUGcx2BrfQt90E/8eV0FBjMGaOSC1EBtt/qUgz94w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4kmGCUv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58D70606A33B;
	Wed, 16 Dec 2026 01:13:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4kmGCUv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EABE1F0156B;
	Wed, 16 Dec 2026 01:13:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797383584;
	bh=wb0mkftk34EGGcwUvAMaGyDXPzI3ZCjRIKzAD3iYVFc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=j4kmGCUvKo1+3ALo97d3IVkXLQMoFrNkoSgbEL+IUTKjf4utvVo311pKTAh+NJUHH
	 WVpdfAZy2oGhUaai7rqgsBwmhMDQf9VOVFQjhXG+w0/8q2SR24iTnemP8chVNxSbw/
	 4tQazH2Ti7RLbD1cTV0R69MZXQk27u/dX8pUhKNHRfF5MLBGAa22PjJKbZ+lUhXJ9T
	 LMO8UTbWXa5OiE7FBBfWKugNzGzeqYGWz7XB6txCg8IvT7gSc2RfzwW8FOlxezl6WG
	 yfDMlYyxNCqskXhh9uAWpknOUJHVGo+pc3y2AbYP2Obp9KrxUy14S/mPqB+LFMMtKc
	 ZdCs6/mYLYWDg==
Date: Wed, 16 Dec 2026 01:12:59 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Waqar Hameed <waqar.hameed@axis.com>
Cc: Arnav Kapoor <kapoorarnav43@gmail.com>, <kernel@axis.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, "Andy
 Shevchenko" <andy@kernel.org>, Andy Shevchenko
 <andriy.shevchenko@intel.com>, <linux-iio@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] iio: proximity: d3323aa: reject negative threshold
 values
Message-ID: <20261216011259.503e7e88@jic23-hlaptop>
In-Reply-To: <pnd4icg13p1.a.out@axis.com>
References: <20261212214426.20708-1-kapoorarnav43@gmail.com>
	<20261212223136.24df5308@jic23-hlaptop>
	<pnd4icg13p1.a.out@axis.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Mon, 14 Dec 2026 12:50:34 +0100
Waqar Hameed <waqar.hameed@axis.com> wrote:

> On Sat, Dec 12, 2026 at 22:31 +0000 Jonathan Cameron <jic23@kernel.org> wrote:
> 
> > On Sun, 13 Dec 2026 03:14:24 +0530
> > Arnav Kapoor <kapoorarnav43@gmail.com> wrote:
> >  
> >> d3323aa_set_threshold() only checks the upper bound of the threshold.
> >> A negative value passes the check and is then converted to the u8
> >> detect_thresh parameter of d3323aa_setup(), so writing -1 sets the
> >> threshold to 255 and writing -200 sets it to 56. The conversion is the
> >> same on 32-bit and 64-bit.
> >> 
> >> Return -EINVAL for negative values too.
> >> 
> >> Fixes: e3d455def515 ("iio: Add driver for Nicera D3-323-AA PIR sensor")
> >> Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>  
> > I mostly think of these as improving on user friendliness rather than
> > really fixing anything.   
> 
> Agree!
> 
> > With that in mind I'll take these what is currently the very slow
> > route and apply the to the testing branch of iio.git which will get
> > rebased on rc1 once available and ultimately go upstream in the 7.6 cycle.
> >
> > Applied like that.  
> 
> Might therefore be a little too late for this, but for the record:
> 
> Reviewed-by: Waqar Hameed <waqar.hameed@axis.com>

At this point the tree is in a state of flux anyway as I'll need to rebase
on rc1 so happy to add tags.  Done so!

J

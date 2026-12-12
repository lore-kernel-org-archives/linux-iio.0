Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797115156;
	b=y23zqQUebz69Aje0COu1H5GuTP1fiBiHtRrKGbkfVilCvIfyo4CTRYxeq2+GnWyF0GXK
	 1DWsvFiP70jWjoqB2BFGtxunMNGT0qj55rncRAeH+NNtJhkaCTlttg8lvEKgtFKBqq8Fi
	 sQuqNEGt5W/EqTRVg+oSPLNo3rUlD/rLGe4mZPQ8syek0v+8udVW6T9HWBZ54WObf693q
	 673J7R5+VWnW01OlXiLnG7n/cyPB4EtKyZAEeUie5LSkWPhPVdPMkfco/xcbPLyaAtEfG
	 jVvczZxMLCFuwerFOH0clxTuhPM78Qsya8W0wtqE1Zlx0IoDybta3dTvv4XRxEbde7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797115156;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VBiwgmV8TsEBt5/MUAtc22yopBRWKSNvI8fDV9kLwoM=;
	b=LNF7mj5NfbrdAAfyqvRZfqkDuSH1X0BxgoslHp/HJ5TZ9Vyw30pn//izXkD1ktBAUIQz
	 +nmyvvmGLF69eupIqJABr1cNCNedgzR/NaCLsAbZcC5Z0fYL2BNWRmiSjPzYpFoBU+aCe
	 5/me0slayLImAaJRZfF0VutioiEF1s0bcFhQt7OhXcu6WBL7h5nuvSCbzvYoLllkOak8E
	 csKS1XHlxFcxRq1YRp3r+IDFTJjBtUAWhR9afRAig3qe2R0p5VU4KepT9XRGj8qq3YtY+
	 JEa71aBrkaK/8sn4Hb7aFOmb+rlaLod/5bipAvXRhj8xmT0JXaMq7/AaXS8vWjamHfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEXmH32C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8923606A31A;
	Sat, 12 Dec 2026 22:39:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEXmH32C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC5CB1F00936;
	Sat, 12 Dec 2026 22:39:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797115156;
	bh=VBiwgmV8TsEBt5/MUAtc22yopBRWKSNvI8fDV9kLwoM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=OEXmH32C+RbOoCQFVCFuvEfHklL8bcRTwrMW3r6iEFqp2vBkPQlePs86j5DbByb2u
	 ayiFo7DQh1n8BPbDoFHricZ6/f4xq9hsUNbkhxfY3AhwScHWAk9MJDSfEcXNwTshJC
	 Uu2D1WX8IVRDH7lULw9Ya1PI9Zq1BjtFSiLnSasO0YUAAkPMU+xF4xJamgjWQKX7e5
	 Aj47dopgj3y0t4DboQA95i5FTwhHLss+MhhcVO3ORA2ELoYTm+tQT5uPJWXnu0OPxD
	 WMQB3zx3Xtyl3X47KFuSzU5v0KM4PiAEYKfytNua2Km3vMoNG8O5ldH4TLuGFjhBpS
	 zdO7Aw0cGYyog==
Date: Sat, 12 Dec 2026 22:39:12 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Ayush Kumar <ayushkumar2.0ds@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] iio: temperature: fix out-of-bounds reads of
 sampling_frequency
Message-ID: <20261212223912.1fed5d79@jic23-hlaptop>
In-Reply-To: <20261212163050.98529-1-ayushkumar2.0ds@gmail.com>
References: <20261212163050.98529-1-ayushkumar2.0ds@gmail.com>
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

On Sat, 12 Dec 2026 22:00:48 +0530
Ayush Kumar <ayushkumar2.0ds@gmail.com> wrote:

> tmp006 and tmp007 index their sampling frequency tables with a rate
> field read from the chip, without checking it against the table. A
> chip left at a rate the table does not describe, for example by
> firmware before the driver probed, makes a read of sampling_frequency
> return memory past the end of the table. Each patch returns -EINVAL for
> such a rate.
> 
> Found by a test harness that runs each driver's unmodified source
> against simulated chips with random register contents, with UBSAN
> enabled. Tested on Linux 6.8 with each driver bound to a simulated
> chip, with and without its fix: without it UBSAN reports the index out
> of range, with it the file fails with -EINVAL and UBSAN is quiet. Not
> tested on hardware.
> 
> The patches, and the harness that found the bugs, were written with
> the help of an AI coding assistant (Claude).

These sit in the fuzzy ground between hardening against the unexpected
and actual bugs.  The first one does seem to be a bug we might see and
I can't be bothered to split these up, so applied to the fixes-togreg
branch of iio.git and marked for stable.

I'm running through these quicker than normal because I'll be rebasing
in a few weeks time anyway and will be travelling with an unknown amount
of time to look at IIO stuff for next few weeks - so trying to clear the
decks as much as possible!

Thanks,

Jonathan


> 
> Changes in v2:
> - Moved the notes on how the bugs were found and tested out of the
>   commit messages, into this letter (Andy, Jonathan).
> 
> v1: https://lore.kernel.org/all/20261211202328.70660-1-ayushkumar2.0ds@gmail.com/
> 
> Ayush Kumar (2):
>   iio: temperature: tmp006: fix out-of-bounds read of sampling_frequency
>   iio: temperature: tmp007: fix out-of-bounds read of sampling_frequency
> 
>  drivers/iio/temperature/tmp006.c | 2 ++
>  drivers/iio/temperature/tmp007.c | 2 ++
>  2 files changed, 4 insertions(+)
> 


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796081009;
	b=oH/vz60btxgFHspqra+L5xsLP2e33LgscyBh2DbS5wVh20t4CNTHF8bj7mX4SAk6lFVd
	 ec2A5RdsKbb35YZTHXc0OzvLNaE/LHJ/766pElA4iu57Hm6hHTGJ2VuujJyuHbdAfLJtH
	 NMnoJcB+NS3v9pZUoKdDqWRUZzaKOwaauy6+ybily2yDztTFOiLOnuxO9iMeBuGnuazO0
	 97X1dfefrvKtTJI5oTxiD9pWlC4HHu8JF+nfRodcJAFKBm8G/Tf5e+GucL8JH1EpvvS/8
	 q/retTlb9pR7IMWNYjU4errRDW5prdPRl0NXeJS5wvlsgFmG6MabYgJzwHgnXJ4+qFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796081009;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jWM/ZrEcWjN7FdsjRw46ISUDcsw3ZcRfXh0SOF7WNA0=;
	b=zVSsLKtDrzayLJJgTKpao3ylTvQZkkxh51D+YwpmWAmnCqy/pbagZqiZ6mlr1jNbflJ+
	 ObQxqq2Ec4We40tvlqJYqoUJEFgQcfCj68RXHTvC7z0xKuvXjV8aRd1Fd7JgwNhyIwwVk
	 IsMd9FT2VDyb4I30AqQNVfFYwVk6sDycUf/hwZxLhcaBYtI/4isANIwQiJLCUi8DbcYzZ
	 Ix+BVzAyN+AG6MERMsgdSPOaHuZWBQ2ilnBstFQe+KA6jI9X/J+WSiEBqaNDgu0Dwi6qC
	 7hSz05lOkWBQtX6aCnIUHeAnf8VoD7LME03PlnFKj8GIJyLdGVX8s8pl83QHPaW/d6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QpvbPmxj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD073606A31A
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 23:23:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QpvbPmxj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86A4F1F000C1;
	Mon, 30 Nov 2026 23:23:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796081009;
	bh=jWM/ZrEcWjN7FdsjRw46ISUDcsw3ZcRfXh0SOF7WNA0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=QpvbPmxjuORCJBEQRIa1+2St6W0Ha708078MvBdPehcOyugf7kFBYTm26up+GZ7+P
	 q5TUGzCIUtnc375555UXIBUSn26d+Zny0B+1aRjAW8+A7dm6r6N3QHpFekFg3rXmTG
	 DSSa0fKuUFF7KD+tohiefq5qoNj6jsrTLoPw9vYHsb5DcXjWYnvYZMSSDDDkjNjqT/
	 acOrQ89ZscDf97tbLIzx1h30orcjyJ1MPRIKDxXhN+fyZC9cs9F5DlgEa4uWRzG+hq
	 9DNJDdf+tw7owQ4+7yYSA/sErGtkA5Rau7n1FwrjQ3X0Lz0YhwpRs+XQ5pdFFtHUTq
	 XNEmneuap/gpQ==
Date: Mon, 30 Nov 2026 23:23:24 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-iio@vger.kernel.org, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>
Subject: Re: [PATCH v2 0/3] iio: Unify __packed use and fix a hidden
 regression
Message-ID: <20261130232324.2cee7809@jic23-hlaptop>
In-Reply-To: <20261130170400.3629799-1-andriy.shevchenko@linux.intel.com>
References: <20261130170400.3629799-1-andriy.shevchenko@linux.intel.com>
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

On Mon, 30 Nov 2026 18:01:10 +0100
Andy Shevchenko <andriy.shevchenko@linux.intel.com> wrote:

> While checking the Sparse errors on IIO subsystem
> (to make it sparse-error-free) I noticed a one issue
> in ssp_sensors driver which appears to be a regression
> that is fixed in patch 1. Patches 2 and 3 to unify the
> style of __packed use over IIO subsystem.
Applied patch 1 to the fixes-togreg branch of iio.git and
2-3 to the testing branch of iio.git.

Patches 2 and 3 actually so closely matched patches from
Adi Nata earlier in the year that b4 picked up tags given for those.
They didn't merge due to some minor comments and process issues.

I didn't carry the tags for these as the source was not
a conventional one.

Thanks,

Jonathan

> 
> In v2:
> - added patches 2 & 3
> - rewrote commit message of patch 1 (Jonathan, Sashiko)
> 
> Andy Shevchenko (3):
>   iio: common: ssp_sensors: Use __packed instead of __packed__
>   iio: chemical: ccs811: Use __packed shortcut for compiler attribute
>   iio: chemical: sgp30: Use __packed shortcut for compiler attribute
> 
>  drivers/iio/chemical/ccs811.c            | 2 +-
>  drivers/iio/chemical/sgp30.c             | 2 +-
>  drivers/iio/common/ssp_sensors/ssp_dev.c | 2 +-
>  3 files changed, 3 insertions(+), 3 deletions(-)
> 


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873694;
	b=ksYaUN0o+dnh132VCNhDO9FG5kKlFqEOPy38ypkcTFaQ0zKC9itoSPgI6o15zTmMuGQo
	 UEdP6LhUtKRehmxB/TZGr2HoUskGr/1Kf1tRUSAFV5lg5iVyVmRWAOIwZdxKzXW5UeLt+
	 SINdedMjryJmTM7MW3wkmW7Y4oDG8Xl/tBhJKyDBKyNNUssX9Y86FfjAQ+xbZ5smYqNn4
	 gz/34S8EBLa0dUZFnzHOs3xQbIfG6uXnm3GabM6g9fq1K8dIyby7ysRn8CJkwwf2hoS6x
	 j42h86ESSF4Oaz3PfocjkMLdPEZnvQJhGqcOrMJi+npxYrgumhyA3ZX7Ht5FzSZJcnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873694;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=17B19CBt7fmylR1nLD0cKLMKmh1B0B2JLopyjcmFsRU=;
	b=FH80EQ1BslRV0Szc0/T3lRDhOL0rDd+SJbTPH6NYuX6wbwsgGSSi8DhEF0iJ+PCHm6i4
	 yrm1TyeK9GD1uZE+QCG3vLgX8Wt160+Tt7lQlWOltGlLCCaMX5saBLkS6pxTX2sn6dofQ
	 Px9orstQdoRZNmAIcnI3HWs8NpBDO6KTNwqiDlks0TkK+wNSuSmaLHXzC7IAvOH8gegIS
	 Asasmght5cYCqilqD0loBOmdkeJlnn9xWCPR+z+KcNGKhmD9w5mxoFsbfcE+kiNdz1jMf
	 hH+KccTon9wwLq7LgZgSRm0dTp0aD5fB5betLJqnnYKmJnbBz6Hoscz78QdrCnyiXFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MDXeqIDf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4935606A31A;
	Thu, 10 Dec 2026 03:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MDXeqIDf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B4CB1F00936;
	Thu, 10 Dec 2026 03:34:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796873693;
	bh=17B19CBt7fmylR1nLD0cKLMKmh1B0B2JLopyjcmFsRU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=MDXeqIDfzUdxZD4fOXEuq4hVRZib8DDLCKGA+8w6ebWjM+sUs+BXSRLanuF+PABjK
	 G1aAwNn3EM0GG5uPD4zSr3ezSW1P6iFK5PFFCA6ejx2dsD6AXBgRkntkCyIbp6Zbu2
	 JhSJmSnpQVeB5lWG2CBjq1kgifzkHN9K6G3D0t7/mny9yIuFipx9lLmbrsCZoENPRH
	 B8Fq7eFcdZqjs5IMpVveFMK8yE2ry+9MWugSUcCIfTdanf7K5Tdv1bEjAUq2hD+8AO
	 0vA9aDnjlxUMxlCJdKZWdQ+/QlPQeBZz0STBia2Om0YERI1vYcLAtFJ76BvxdW03mD
	 b7ICbYpleF9zg==
Date: Thu, 10 Dec 2026 03:34:46 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Joshua Crofts <crofts@kernel.org>
Cc: Yu-Ti Kuo <yuti@eastwillow.dev>, David Lechner <dlechner@baylibre.com>,
 Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko
 <andy@kernel.org>, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
 Stefan =?UTF-8?B?QnLDvG5z?= <stefan.bruens@rwth-aachen.de>, Arnav Kapoor
 <kapoorarnav43@gmail.com>, Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: Re: [PATCH v3 0/2] iio: adc: ina2xx: Fix capture thread delay math
Message-ID: <20261210033446.7eeb22bc@jic23-hlaptop>
In-Reply-To: <0436a455-f964-4225-a75f-13e4709a1a47@kernel.org>
References: <20261208143119.679788-1-yuti@eastwillow.dev>
	<0436a455-f964-4225-a75f-13e4709a1a47@kernel.org>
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

On Tue, 8 Dec 2026 16:24:27 +0100
Joshua Crofts <crofts@kernel.org> wrote:

> On 08-Dec-26 15:31, Yu-Ti Kuo wrote:
> > Fix two delay calculation bugs in ina2xx_capture_thread() that can
> > stall the capture thread and hang buffer teardown.
> > 
> > Changes in v3:
> > - Put timespec64_add_ns() in patch 1 on a single line (Andy).
> > - Replace 1000 with NSEC_PER_USEC in patch 1 for consistency (Andy).
> > 
> > Changes in v2:
> > - Split into two patches and shorten commit messages.
> > - Explain and add an inline comment for halving short sampling periods.
> > - Drop v1 Reviewed-by tag due to splitting the patch.
> > 
> > v2: https://lore.kernel.org/linux-iio/20261207141441.7488-1-yuti@eastwillow.dev/
> > v1: https://lore.kernel.org/linux-iio/20261201172037.107305-1-yuti@eastwillow.dev/
> > 
> > Yu-Ti Kuo (2):
> >   iio: adc: ina2xx: Fix 32-bit overflow in delay
> >   iio: adc: ina2xx: Avoid negative sync poll delay
> > 
> >  drivers/iio/adc/ina2xx-adc.c | 17 +++++++++++++----
> >  1 file changed, 13 insertions(+), 4 deletions(-)
> > 
> > 
> > base-commit: 2491ffb7ce9661fca8ecd40c74dd3e0e8dcef646  
> 
> LGTM.
> 
> Reviewed-by: Joshua Crofts <crofts@kernel.org>
> 

Applied to the togreg branch of iio.git.
Thanks,

Jonathan

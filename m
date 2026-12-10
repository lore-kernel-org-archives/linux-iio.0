Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868533;
	b=Dz7ba0su2o6+1aoz5gzNCXpkorP+TqdlrSubeMS4u1CoATBx5IoWERGfb4DFEjHSXFpF
	 FImwA9jnjUYtDnD6AFAgDADOU7atmgGNdbNI7Nd4QBRqbGUBipy0W6YO3Wwq8cqAMvk9v
	 KW9a45iRc4yE1fUbcq+ACfVidZsqVryZZoJst0BCxhYcMcHhha9JXkaNz/gN58xqHG84n
	 B+OrFcWgAnOmIg3pADZAscgQ/RcdM94wU3C4IIPdOOAppKRwXX6eJ99CPVy4yvS1nUBuy
	 PBaqP1Jcq2YwLEQ79sWNXnmjZAdSVZIJq6SMmbgm8tRY1p8IX1GGoYG3tzrgta3HDkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868533;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hJ8zFJwLxY22PJDocECFQuSVn8rwc7TfwlaLs9Ks8Y0=;
	b=nn+gQcweXzQIspi6HT88d5gIbGPJUtc30pKrwj+v+Oz1mDyjtLCBLt68mgYppmHexAba
	 J91Fb1fsJX0wF6lMAIGRw8FYyyUv5enBCjA13zpLnPx5rBH2lniC1SjrHDStYY9A6YvLP
	 d0ZvkiTJQhMeCAOyMrtu2Sd/0sP7wjwvse3xd341AWCKxcdxvkA3fxmcwcUb0ECMkfUsm
	 2hhAfzIEUToRYEtxteu1o4fDly3gPh37lPZ5Bpxca9IL7iAIibCEnSN2rpPcYVC0Ms0vH
	 JAq+OeuZbFevRl75urBeqzfDK1mLfh7FeehXE4rj7YyilHh96xsuhCUXQMcJk/+kAUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EF0WHGXM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA94606A31A
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 02:08:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EF0WHGXM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76EC71F0092B;
	Thu, 10 Dec 2026 02:08:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796868533;
	bh=hJ8zFJwLxY22PJDocECFQuSVn8rwc7TfwlaLs9Ks8Y0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=EF0WHGXMNPdB/0t6+wwRAiN5wgSIDdyMQj5FhvQ6Fz2EluDpUMnGScYvashBP0kZH
	 WmWx0MSrl3WVHqMSwv/hwSYioSRHNdbEz2qjnDynp9wDqg4ENOv0W0l7AMdG/4oggi
	 e7XJm+jNCTGVCPPHMjpNOrEGP8Dzk/CU/2fjdSLJqQORIO7iFQdAFPJPCckNwKUeIr
	 RnAx4KhBNZH0pTYGhKNBRYHc+cEWWf+O8YyYK9STjOb0SOA5JRVReEpL7cTSdSyiXy
	 hwQp82k++q5vLprYOyK5xyNrRtkfLeZCtcqoT89HEa0ZVMYqu9QV7dWw3sIryUqdxv
	 E0LzcSHiNxRgQ==
Date: Thu, 10 Dec 2026 02:08:47 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: "Jakkapong Saksrisuwan" <me@jakkapong.dev>
Cc: "Andy Shevchenko" <andriy.shevchenko@intel.com>,
 <linux-iio@vger.kernel.org>, <dlechner@baylibre.com>, <nuno.sa@analog.com>,
 <andy@kernel.org>, <josua@solid-run.com>, <architanant5@gmail.com>
Subject: Re: [PATCH 2/2] iio: adc: ti-ads1015: Add support for TLA2021
Message-ID: <20261210020847.07d4f271@jic23-hlaptop>
In-Reply-To: <DNFDVOBQBDFK.1ZD9BF9TQXMSD@jakkapong.dev>
References: <20261208100657.76724-1-me@jakkapong.dev>
	<20261208100657.76724-3-me@jakkapong.dev>
	<axf0in16NpEQx_Mb@ashevche-desk.local>
	<DNFDVOBQBDFK.1ZD9BF9TQXMSD@jakkapong.dev>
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

On Tue, 08 Dec 2026 20:25:50 +0700
"Jakkapong Saksrisuwan" <me@jakkapong.dev> wrote:

> On Tue Dec 8, 2026 at 7:14 PM +07, Andy Shevchenko wrote:
> >>  	const int			*scale;
> >>  	const int			scale_len;
> >>  	bool				has_comparator;
> >> +	bool				no_pga;  
> >
> > To me sounds like it should be inverted and called has_pga.
> > Yes, it will require to update all other chip info to set
> > it to true. But it will get the consistent field naming schema.
> >  
> >>  };  
> 
> was minimizing line of changes.
> will change to has_pga in v2 if there's no further comment on the
> contrary.
> 
Nothing extra from me. Rest of this looks clean.

Note, no rush for new version as at this point we are looking at merging
things for next cycle, not the one that starts in about 10 days time

Thanks,

Jonathan



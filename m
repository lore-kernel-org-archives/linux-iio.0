Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796509829;
	b=z26Qe5IsMhmL4mkTGyF01J4oJuYqaLGhs+wLSTKsVhIru2Gv4921Eww+uEF4meAXgrAf
	 Eo7eFiZQ7KFPa0sG6Ps2FrGTfqu3GFI1LjDpDUo5HVLNsR41Xp5Hk53GuM12vmuk9AlSr
	 C9PeepvnXSqkhV40+vI+oYXCC8fPIpf1AG7U7ezpgeMoDJ70Pc2xRvVEb0nR2pLIrNtFH
	 nG8YOb+9AMLJTSkRWAsxbE5QS1ERJhfjwz3CzS56QmyuxpgvL7LFnPW85En5OPHw9zLO7
	 8NCYc6VHQPVRBaoDVsrkDF5r1z2jgAl2sGCsRJu9HjjubH4GOJYNWKpPiPBwIzXRWAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796509829;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AYiZFtHwbG8d/B1lrH3KC9iJy8DXHv1kxhYrfX12oeY=;
	b=lad/ow0VBFAAoaxUlgczMEjHVbC9UYKLoEfE1Gdt5//7ad7yFQeDX9IPOSHlzStK8klW
	 Co7iU66GgAcNws76iNY/iksLxWurrQ+athZa/tqts1Z3q4H7rrV8MOKlmih6HnSQGuQIG
	 HVV6PdxmcM1sm8aP5DK6R+eCkO2Fj04qbU1BHsMV0eO/njRRhXihGG+Nnnf+PfcKpXdo+
	 Oc7DCsq7bB3MWYCyKtNHYh1MJXz7jMiFHJb9paqt7vSJ2Yr+iDD7e+TRJ8lX6oCqutq2B
	 i8q8MJTvw4mXeCEPh+dGg4BGUY0B7Vllg70INs1TFI5vAFgZ8hnTMwkdMzqsqECi0XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dbreAXZE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE600606A337;
	Sat,  5 Dec 2026 22:30:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dbreAXZE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED8591F0092B;
	Sat,  5 Dec 2026 22:30:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796509828;
	bh=AYiZFtHwbG8d/B1lrH3KC9iJy8DXHv1kxhYrfX12oeY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=dbreAXZEN4/epft+a8oWNQJHolblWhjNXDosCQjgvQqp2KFVf8Kgw0NR67EQHpltK
	 V6OxMfPZeq88QnQourhdhN2VSCUt6Wpt1f4g9Za2uIpreVjRrk85sPvRjbdLwKgmgd
	 JJhvM8OQijxGnIsYHT0c7k3pWpIuCZDnthRgLzU+1dW+b88GMC4RD8AWwU3wogqqR9
	 BsrztYV6IeaBrMqI58Ar8I0FbMwV8y58kRfzKclYRNWZQOlz142qJoLzPGMPrhignp
	 W9EItVDDqq+oUWOWfpeCWqq4r+HV4htCFKTDt4k6P33QdKHuAVi/uQRzbQG3gDn2hJ
	 owvzbPn2qYQzw==
Date: Sat, 5 Dec 2026 22:30:22 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>,
 linux-iio@vger.kernel.org, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Michal Simek <michal.simek@amd.com>, Sai Krishna Potthuri
 <sai.krishna.potthuri@amd.com>, Prasanna Kumar T S M
 <ptsm@linux.microsoft.com>, linux-kernel@vger.kernel.org, git@amd.com,
 amitrkcian2002@gmail.com
Subject: Re: [PATCH v2 0/3] iio: adc: versal-sysmon: Fix interrupt teardown
 and hysteresis, update maintainers
Message-ID: <20261205223022.0f63234b@jic23-hlaptop>
In-Reply-To: <axPvSvSnpEBBfPyr@ashevche-desk.local>
References: <20261130101937.1022383-1-amit.kumar-mahapatra@amd.com>
	<20261205010519.3ebe3627@jic23-hlaptop>
	<axPvSvSnpEBBfPyr@ashevche-desk.local>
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

On Sat, 5 Dec 2026 13:02:34 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Sat, Dec 05, 2026 at 01:05:32AM +0000, Jonathan Cameron wrote:
> > On Mon, 30 Nov 2026 15:49:34 +0530
> > Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com> wrote:
> >   
> > > This patch series:
> > > - Fixes a race between the interrupt teardown and the interrupt handler
> > > - Validates the temperature hysteresis written by userspace and read
> > >   from hardware at probe
> > > - Updates the Versal SysMon maintainers: removes Salih Erim, who is no
> > >   longer with AMD, and adds myself  
> > 
> > The fixes branch of iio is more or less closed given where we are the
> > cycle and approaching holiday season.
> > 
> > As such I've queued this on testing branch of iio.git for the next
> > merge windows + marked for stable so it gets backported after that.  
> 
> A bit of offtopic here, but for a couple of weeks I see no changes in Linux
> Next with regard to IIO subsystem. Have you forgotten to push the respective
> branch(es)?

There was a merge conflect between the fixes branch and the main one that
I wanted to resolve before pushing out.  Then I was just slow after merging
in rc4.

Should be reasonably up to date next time linux-next gets built.




> 


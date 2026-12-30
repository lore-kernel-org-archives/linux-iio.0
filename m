Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630785;
	b=k1WhCEisL5bRDsWriE2ybIydOkM7Gq+/IZuH6QWYJDjXabbyFOwN/3ROZHQMYJASykOl
	 y2Bi+mBjNyTfhYzxcz/QVBx/myVdZHuE5KEn77Y6acD0UHfT1DgHiM9VPJLdKYb5l96kM
	 +c81PZafmDw0m+h5ik3tlSSPuYlOyQNh16Xoq3fstyjokchwUMZIevtoH/DhH+Xf6iDkJ
	 KZwgJSOTiPXLQf9yUx2+oWAlgW3a2vsDTSCHj62GeczwYTX44R+tZ8kdxaH1sRL7gVNxH
	 vqWQNePTRPO/YuSDy2YxCZl8vrfy/Y3PeSDIZd1L6C/YoyfnNx0mUWW+JYUKKj+AiXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630785;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=22YBFBXJr64HuoRQNSyJed0pUhYgLR25RMAqxogHyY8=;
	b=IueU4rVp1AKjw3wGShen+zsS/tH5KuCTimspzK4XYjTdNZ2YqCbMrbPpCbEEwLBFaAMj
	 pvgajt3RRVVXJBoGkk/J/XpmiBVRO64Vi6SEo1jB0DERgA9dtej4ZO5soztHjMlMhzCNH
	 BTV7NhdZvx8BMLPhkN09a3BWOiNlYirEcqsjXxZzrXmP9VtTfQWo2MUH2XSup9PdZwZLI
	 Sc5VDcgrVFEAe4061gs48oLoS16jI13/bEQOeC2GoLBCx4c1BVRzJhkR8eZLntGOukaM6
	 38GYJeJwpKtitxud4TulpuTwRB4b2gBfPIi0cS0mFKUdSQHl0mkacdfB/qWe9ZGJedg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="S1K62/eV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B07F606A31F
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 11:39:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1K62/eV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 885221F000DA;
	Wed, 30 Dec 2026 11:39:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798630784;
	bh=22YBFBXJr64HuoRQNSyJed0pUhYgLR25RMAqxogHyY8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=S1K62/eV4azWzYCnDzRH3H1mN4WWrBDmU0RZ1/NxjXL8TSaZc5Uc7BWSnASAIK5lE
	 /LI0FdCKtMRKT+a6dyDn7JEl/vS0nMN/dhD96BqxuDs8kGo5BsK0uVy+AncMEuLe3w
	 gDBt96V5QFzIwJZiTzt6y5BQ6gDYNsrFStqcfHTYzqGRc0u9xa5n0bwwlwgRwcn54C
	 hcdtPqHJo1r4rm/GiX9Ca/cm7dS/3ssFRdrHCN97RXcSaKXfqlL9xXOrBuGR+aUD82
	 50rZoZnu/I5kn4ewSoalUIGwEjHZyMwMqdjQLNda3ZRDekB4ebke5E2/tz8lp32xCT
	 Nvl/YpjRWIxvQ==
Message-ID: <fb3bb98b-b54e-49bc-af33-a2f83389c76d@kernel.org>
Date: Wed, 30 Dec 2026 12:39:40 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v2 0/3] iio: chemical: sgp40: cleanups and BIT()
 conversion
To: Congqiang Gao <2653430692@qq.com>, Andreas Klinger <ak@it-klinger.de>
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner
 <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
References: <tencent_75BDE587EBF6809D74472903AEB6443D1505@qq.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <tencent_75BDE587EBF6809D74472903AEB6443D1505@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 30-Dec-26 11:23, Congqiang Gao wrote:
> This series cleans up whitespace issues in the Sensirion SGP40 driver
> reported by checkpatch.pl and converts open-coded bit shifts to BIT().
> 
> v1 -> v2:
> - Split the sgp40_calc_voc() whitespace fix into a separate patch.
> - Sort local variables in reverse xmas tree order in sgp40_exp().
> - Add a patch converting open-coded shifts to BIT(), as suggested
>   during review.
> 
> Congqiang Gao (3):
>   iio: chemical: sgp40: fix indentation in sgp40_exp()
>   iio: chemical: sgp40: use BIT() macro
>   iio: chemical: sgp40: fix whitespace in sgp40_calc_voc()
> 
>  drivers/iio/chemical/sgp40.c | 74 ++++++++++++++++++------------------
>  1 file changed, 37 insertions(+), 37 deletions(-)
> 

Something must be wrong with your workflow, as the patches themselves aren't replies
to the cover letter.

-- 
Kind regards,
Joshua Crofts


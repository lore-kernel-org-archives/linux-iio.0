Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640169;
	b=Xoo68azgPTQ3BvZDbPMG6kbVwSsOuZVllqhWvLelpxy41obfD7aCGORmFqTblx+lCA/t
	 o3gYhQUJrhp3M/SII7b5iql4bfHOe5CS1TSjdWznGaqqOM75noWDrMbJu+URC0IQy17zd
	 59LljjJGLC6bp6XkQHKKmb/NAMDqTdoRv1Fkp/4PcANlYuPwUMPZLP4cMtl6wWRowG3Zu
	 x6LVcEBlQofXjidPE8LD/3skKVGy0AfTmA1uK5sTLPf/DSCtOU8CBGh3I3cxHpwkgkRG8
	 jWVsiEqet8rO7mD9uEiwx7IZH6cM4zanY3JHeIxo9So4H6vdRAPhyC3IjOQvZ8syJjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640169;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VKBNffB1IrbntqIjfAXD5FqNT95lNWKsj61Cn+L1Znk=;
	b=ldkcpwR56ewl2LiuZNg9VSBfM0DWkNpt7iXAkq5j1xa/SxKih0RJTWWlgIIJE2bZdCdp
	 cUlXoBoHvmlrqvoMe/LiQj/Qm+EV7eWMOXOMISjZUkE4+fHBo4alvTwoujHMMcufX+WnD
	 84GDrFzSkyBmc3G3z3flujNSjdqimCn0BrizoMkhJ64V79lXaPJxQtbqhAOuHOf0ZVRWb
	 cDFf2xnk0UhqWz+Xwi9cfCAfoFwoi2tqUSnpaRxwLDFm1Ozk6Sh7g+e5BUukX1uoinBWi
	 Kk+pCzjW5nGEDG6whSvbWV8hQx0uP1A97xXNiNziMNWzqQMD6DGi4UKcQkDaDvkpJuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DK7w0Ify;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45BBE606A31F;
	Wed, 30 Dec 2026 14:16:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DK7w0Ify
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 007A11F000DA;
	Wed, 30 Dec 2026 14:16:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798640168;
	bh=VKBNffB1IrbntqIjfAXD5FqNT95lNWKsj61Cn+L1Znk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=DK7w0IfyE/uDtXJSo73/2X2xU+JcyuyW3bmTNi+3LnSeYwruoma3UCORc1QryTQiZ
	 HWK4XltHccuzIm64oKPB9RTnrDejrr9rA1pepy4PeBanGwFB5Rghc7Hf7nnPbxnttb
	 gz6M9FYdh0YdRNwAgDnmBxNWRxIFAmXzKawRWBjflmWFkS9hJ6h6/LNgRy9RkYfkN2
	 wKia7pVxc3jCvMAO2LSkDNFINzl+UgRWKKQyS4NjzFC5OsngXDjGt7E6WQuASlcjVF
	 mk/ekEIh4Lo+VlQF0SCw2w9sc3LsHcsfUcYaL3nYPF/Qwd/mHRf4y+eT/0wYl2wTNf
	 z2waN7mgPlCpg==
Date: Wed, 30 Dec 2026 14:15:59 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Punnay Sharma <punnaysharma805@gmail.com>
Cc: Michael Hennerich <Michael.Hennerich@analog.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, linux-iio@vger.kernel.org,
 linux-staging@lists.linux.dev, linux@analog.com, Marcelo Schmitt
 <marcelo.schmitt1@gmail.com>
Subject: Re: [PATCH v4 6/8] staging: iio: impedance-analyzer: ad5933: clean
 up frequency handling
Message-ID: <20261230141559.5b8e87a6@jic23-hlaptop>
In-Reply-To: <20261214145256.196744-7-punnaysharma805@gmail.com>
References: <20261214145256.196744-1-punnaysharma805@gmail.com>
	<20261214145256.196744-7-punnaysharma805@gmail.com>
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

On Mon, 14 Dec 2026 20:22:54 +0530
Punnay Sharma <punnaysharma805@gmail.com> wrote:

> ad5933_set_freq() takes the frequency as unsigned long, but it is at
> most 100 kHz and gets stored in an unsigned int. ad5933_show_frequency()
> still uses BIT(27) and 0xFFFFFF, and casts both sides of a multiply to
> u64 although freqreg already is u64.
> 
> Take an unsigned int in ad5933_set_freq(), like the helpers, use the
> frequency defines in ad5933_show_frequency() and drop the casts. No
> functional change.
> 
> Suggested-by: Andy Shevchenko <andy@kernel.org>
> Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
Stands on it's own, so applied.

thanks,

Jonathan

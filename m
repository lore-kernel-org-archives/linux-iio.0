Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798819782;
	b=fwqdyHo0naLksVO9LCtyKZUqCtLsqa31R0Rc9ODVBL7yaNyxIEYcNOmHrhz96vJpNQq8
	 P31RmSRVqDfS8mUJTz885w3ci70PSa3QVYOnr1N4viEkCn3naH3f5g0S0TZ6tiQkOKIP/
	 AMn5cWVGgD03q4FUq713tDj9yqbKXyxj0eQI+PGvzpYsCrbSVyeNNqWL/tK2EFUpXwjEb
	 Dph08VmZbAWH9H6MAazW5voqphdpp75aSN9fWMv415wHsCtTTtB+bmbhDIwGc9NcWhUeP
	 dRuDphcetqHK721p1avF6a1E8KVu398CzjkJIoiWj9tdSugvpI222A8oJvCyHcBGkGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798819782;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RjXZdX9T0XdCeX6VLTqKPC9Irrq/TmdE6kas2Qt5458=;
	b=Jq9RBTRc4Z8/kR8b7oK8rw8xTB6GKv04gueC5gyI//AnOps/rz08Q4GU/IL6ORQMAt5i
	 j/bqGWx5GsloXJB0BNoN7VA25KnHbHB4EIjmVI2Rh9V0xDUaZHfzhR/9F4xnns6x3+PG5
	 1P36/CiK2ljsyX2moTNVjg0Ua7MwkGwvc7A2N0m1a8ogp5diEa7HSS4chh/LfuxqV/Co/
	 dRXV/RlhMZBoF7DfeuFDPMRIqGHTkp9sbAzqs8Z96rFfFEEDk1c3KsIac8MwLirTa7ZBP
	 Y9c9I643WxrH7/zBso0Idl34QF3Kai7673W1lnbzcRqftRRi9K1a0Nok6IajleDOGAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cuGMOyGc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F9F1606A31F
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 16:09:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cuGMOyGc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C95041F000C4;
	Fri,  1 Jan 2027 16:09:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798819781;
	bh=RjXZdX9T0XdCeX6VLTqKPC9Irrq/TmdE6kas2Qt5458=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=cuGMOyGcPwueAfUBhqfN10TUowC+zU9R8FOW513IKSz1tTIm2NY5YH0luXFojdEri
	 JbUy84+HaZBIfhpvsiJiuI7RMcgEbTywYT5V5jMxGFmENlSYJZVJcZMEtdR344OoFf
	 KXcBMDajCDqSj46D74PfIs169LDGM5IRecKyiTv5of5ZvwZukfLxbByGFDnA9tIEND
	 Cp15f/O6v1aysZpC6dSFO5BGB8zMjoEByZsbGwxCps/ILKQfqYq4IURYUUoL2FxSRO
	 E8FUTpqBDzk49wjXQhKeUknAs1qdNBhq7CXYNVkH4b9jNENv2xIC9aO3dMJ8hu8CLx
	 gv2b2bVhYcfdg==
Date: Fri, 1 Jan 2027 16:09:34 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Siratul Islam <siratul.islam@linux.dev>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, hexin@hexin.host, Andy Shevchenko
 <andriy.shevchenko@intel.com>
Subject: Re: [PATCH RFC v2 0/4] iio: add mount matrix helpers to core
Message-ID: <20270101160934.6e7b6e00@jic23-hlaptop>
In-Reply-To: <20270101-rfc-iio-core-mount-matrix-v2-0-64ac5debb4b0@linux.dev>
References: <20270101-rfc-iio-core-mount-matrix-v2-0-64ac5debb4b0@linux.dev>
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

On Fri, 01 Jan 2027 04:22:19 +0600
Siratul Islam <siratul.islam@linux.dev> wrote:

> This series adds helpers to core for mount matrix registration
> so that drivers don't have to reinvent the same process every time.
> 
> Add iio_mount_matrix_info* to iio_dev_opaque and allocate it for
> the drivers internally, only when needed. The commonly used check for
> ACPI and fall back to "mount-matrix" property is now also handled internally
> so one function call for both.
> 
> All of the mount matrix logic of most drivers can now be moved to the
> core bar the registration. New drivers are expected to use
> SHARED_BY_ALL. An _ext helper exists for backwards compatibility and for
> drivers that cant work with SHARED_BY_ALL.
> 
> Also updated 3 drivers to use the new API for demo. 
> 
> I think the idea works. But I'm not sure if I executed it perfectly. I'm
> learning the internals of IIO as I'm going and always love feedback.
> 
> This RFC was motivated by discussions between Andy and Jonathan[1]
> 
> [1]: https://lore.kernel.org/all/20261205004836.6dc38fa0@jic23-hlaptop/
> 
> Signed-off-by: Siratul Islam <siratul.islam@linux.dev>
> ---
Coming together nicely.  Drop the RFC for v3 though as this looks nearly
ready to merge to me so we want normal review rather than the 'special
attention' RFCs get (i.e. mostly ignored by some reviewers ;)

Jonathan

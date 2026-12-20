Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797799405;
	b=XgmbOv7VUgUSjm73LLUL9VTa1qhA4F+4h82oZu9ry/HkIe1E9bS+OtmSpYAjGlkXJrI4
	 ln4bnDHGc78sQYKQ1UbD7LjUaJosCj5tk9+d1DKVrfdUJEXyp6yuxtwVJhdwEAk/uNg9U
	 8pP+UDvD3FBH5RVCGmITZzZDdEM64qFVM7jLa2LJavkPjh/UHd351xtrkK2lcwG9DBnsF
	 L7ZqOkW2vCNF8ZaTzkgEVm+FZhMJNImdNmVB8qmbILzmr1W+hK1/1yejb7V9t+tUfkQiv
	 hCLKnqrsPtNofHqrinhzkyWc6Ol/g+1NqFcfe9bK3bQyyDx11DNozGOnykdK1v1EfqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797799405;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/AWSWyJ/EdTFeWMzSyaXr7riuPh2jZkenVqsvn5jSLQ=;
	b=loJ4g53SAGsDyadu3sjYi1N1/hXbdxYOfaaGX2Nl7gAGGfmpPCEwcGmmEspWhHEI9ODB
	 plqZzOEJ2heF98QvbmjfGvvEUhPMNRIQfc87A7MhvSKV5b+sG4fQEnX/v2CGlPb5DBs0y
	 y/gQFtvcXG1cyOTy0Tp9k9oByR6ucyWLakWSC2gIg1DyyL6RX6CXWuo141/nm7f8lFRfP
	 InCGAK2vkxbsLDuwKl5NazPo4gKZtrci0jTlvit2gF8Z7LduXGVB79tqUQqwpdx8j7gMQ
	 OEUllzbES6gsiXX12+U1h4ShtDgWzqhUubLMMgAsA+9jsXHtJ51ew+E6ximSQTzJ4JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ltxsedvg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EED9606A31A
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 20:43:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ltxsedvg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64C1C1F000D9;
	Sun, 20 Dec 2026 20:43:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797799404;
	bh=/AWSWyJ/EdTFeWMzSyaXr7riuPh2jZkenVqsvn5jSLQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ltxsedvgeO0c4dAakXGwwLFBQWJwdNJlM6NAxF9f9l9M6fVA7KzrvqCn1nHrahRYq
	 +2OQGw0oE7+6bJLluiRuK5R3x8YL46L25P0fwVv3Uo4Y8AHFbV6p9jggbca3f4z7sP
	 XVjMAq1noLxqYKiOvP76AWFWJfV25yDIDkTTlhTs5sWMHu9byRXgwFlDJBYyTxnNRy
	 9QOerxyINTP6KKjh99u0wWHHY781TEKDlXqwufQVit9/s6cqu4WIX7HkOXsZ7Au9bF
	 gLuw2fccGGNrBXuNZmgW3r0sQHAsYm9XsY0iUqKUEDqc3wH8aqaqegA2EgfPJyZ9+n
	 fc4e2d5hZGvVQ==
Date: Sun, 20 Dec 2026 20:43:16 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org
Subject: Re: [PATCH v2 0/2] iio: light: gp2ap020a00f: fix scan buffer
 lifetime and remove ordering
Message-ID: <20261220204316.2983ffee@jic23-hlaptop>
In-Reply-To: <20261217141116.191004-1-vineet789thakran@gmail.com>
References: <20261217141116.191004-1-vineet789thakran@gmail.com>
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

On Thu, 17 Dec 2026 14:11:14 +0000
Vineet Thakran <vineet789thakran@gmail.com> wrote:

> This series fixes two bugs in the gp2ap020a00f driver:
> 
> 1. The scan buffer is allocated after the poll function is attached and
>    freed before it is detached, and it is leaked if disabling the
>    buffer fails part way.
> 2. remove() shuts the sensor down before unregistering the IIO device,
>    so the sensor can be turned back on through sysfs in between.
> 
> The series is compile-tested only (W=1, sparse, checkpatch --strict);
> I don't have GP2AP020A00F hardware to test on.
> 
> Changes in v2:
> - 1/2: embed the buffer in the driver data instead of moving the runtime
>   allocation (Jonathan).
> - 2/2: no changes.
> 
> v1: https://lore.kernel.org/r/20261213105148.236017-1-vineet789thakran@gmail.com
> 
> Vineet Thakran (2):
>   iio: light: gp2ap020a00f: fix the lifetime of the scan buffer
>   iio: light: gp2ap020a00f: shut the sensor down after unregistering
> 
>  drivers/iio/light/gp2ap020a00f.c | 12 ++++--------
>  1 file changed, 4 insertions(+), 8 deletions(-)
> 
> 
> base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1

Applied to the fixes-togreg-for-7.5 temporary branch.

Will send a pull request sometime after rc1 is available.

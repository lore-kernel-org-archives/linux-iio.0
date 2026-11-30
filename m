Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038969;
	b=G4gG/HDwKQ0AfXxUMx9dZq/yzPPT85/TeiH01QXioP3pXgYjKVT3bvJI57JNGXe/2OmW
	 XIzx2wzZCOr0i8uMq+7w+tkRPMgU/HoIXi3vvxlwFwNotvthGoocUMX6zzshLQ/C+0AyW
	 f4iS6EeDEme0dgeaXY9bbCuFzyCmD/Xk018oCZ1f3gAa/hPMnMCzcOfda5wFQz1E17kJJ
	 voSdeOXHn/k5/l5DqRQODoFx4i+C4sCvRoo19ONaN3b3q1rXZIbvfpPViHYbAQmdi4DBI
	 Yxy0nmMRSn2W8zTDn+CaN7UZ0o2LdZArWP55swcgJ6Bzk0SHpslvXVxskte+PRUWcLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038969;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=oaU5VLn0wNItPgVTrYESmPXDfsfRU6witG1DztdZkIA=;
	b=O0t0oukCOhd8K0uj44joT/W/DyATn2V2tD+2no+S6qkKh213npT4KanxVAkZoE5Pgiso
	 R0ACfwwkeQtT0iHdzXr5EosBEvQiyd5oeQT550IDaxGelmp2il0e8mGIibYdRXXEy90kq
	 YrPpRZCkGVQiSvDl4ufUGGwQgIeGlcc1+US1MJ2wqQD5zC8k8V2+p8cqxUmWcKFsRwoQc
	 pC4w+3WO1iO8RDIiy5TRF7KuXRTezhHl17DaICuWZoCxHKpikPFBExBcVT2OOCIv2U2pT
	 OdMjyOPEKSdlfFt3GWy6ui9CdoVtJh04x8G8wYSe6NvHt0k02J1ORgEPuH8zvQCGImg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E4DlNRpD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C943606A325;
	Mon, 30 Nov 2026 11:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E4DlNRpD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12DD41F00897;
	Mon, 30 Nov 2026 11:42:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796038969;
	bh=oaU5VLn0wNItPgVTrYESmPXDfsfRU6witG1DztdZkIA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=E4DlNRpDOy8KEipQWZZ5UeRJ/93M6PFBjdd7PxqrfM5iKe7c5d9gCC2qcmK5fXoSJ
	 eXiwfe8enYZPUDEUW2O3SRgTphnEnnhWppu7s7yUjHMM2kIny4+g2VJsj6cYxQIc6q
	 +cx0gyQoHL7gAIcCURJtvFc4pAZZKgC6w+hXVav2lDW3CsKyDflHnB8LsaA39Am1my
	 N76eCGfEM+sHojiUZ/5z2bMPvzWQntRMNJJWfspHRxQXPy8jzGza59E4U1KeC3z4Y8
	 JjgbOiYYIaC3dqHeHdPOG86h8ib4tM+YofhqabeiyoYj+p+Kf+oEF9c+KkAaDidBg1
	 sZKUW97l5JkUg==
Message-ID: <d644f5de-42e4-481e-a2d6-799f5bd1fb3d@kernel.org>
Date: Mon, 30 Nov 2026 12:42:43 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [RFC PATCH v7 0/4] iio: position: add Rust driver for ams AS5600
To: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>,
 Jonathan Cameron <jic23@kernel.org>, Miguel Ojeda <ojeda@kernel.org>,
 Igor Korotin <igor.korotin@linux.dev>, Danilo Krummrich <dakr@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, Alice Ryhl <aliceryhl@google.com>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Mark Brown <broonie@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org,
 linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org,
 driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261109155743.83740-1-muchamadcoirulanwar@gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261109155743.83740-1-muchamadcoirulanwar@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 09-Nov-26 16:57, Muchamad Coirul Anwar wrote:
>  create mode 100644 drivers/iio/position/as5600.rs
>  create mode 100644 rust/kernel/iio.rs

How about adding entries to MAINTAINERS for the driver and for the abstraction?
Would be good for you to get Cc'd on Rust related stuff for IIO.

-- 
Kind regards,
Joshua Crofts


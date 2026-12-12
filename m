Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797057892;
	b=ShSp9k8E50oXrNQdxq/9PfnlCivnT0fr4bB6vz8E9Xg9tURVzxIRdUJFrhaEyNYMljNa
	 jYoToRLYD+BjaNoHGcRAM6+z9Lu6GgHDEYYJtp6CVEhXge+YVIXHCmx+dQUbGsDfklH89
	 XWEFH3AHg5wXU2c0zyLh/SiMahA4BLCGtMBdZMIzIzWoaa+0+OHk8ibbkih2k52Mwn16w
	 V6xX09oeVa6zupF3OY3uSt1Gg5TtoCwJ+iCs8N0Hkc8kaHQf+EX6hePHydUGhgYJMA8qD
	 3qd5bobfzqXcFLPtyeLrsyk2hklU239ZXd5Iq7bRSn7I7XP4wrelwKI+1wyuZ+Vz1cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797057892;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JrJ5ODlXK86sF8ex8MKuu2ngDA/k4wWK5y6Ny1q05xQ=;
	b=p02lJscCWAZ4KDC+X2KTXLRI4i4yaHyZOeiLm41Q4a3dBWOcwRkc6qCYG1WXh/91c5f+
	 QlNOPI0OrkOfn1VGO9/TvkTokT+FSN3WsXx452PIlkCikFUGCYA06CaR9pz8UsAWDoVq1
	 o6xSSXgEqxhXQFpsAvkBIsTKGtRVreq8/IqSfjWjQuDqmIpP00FATo5BUsAzJyQmtczlB
	 ZVpNlk+s/sGIZXAIFuasdQrDYhezi/ECmglEKTFQPJ2bvqPnOU/mFbHUcZOhjzzxt4LyI
	 96znFx4df1aQ/C28cx0zgQUiF8JSnRVbn2H1c+j5hmvsyejFtVqj0D8sJDeQ2sWJ7Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gHrMFnl0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F786606A31A;
	Sat, 12 Dec 2026 06:44:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gHrMFnl0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DF8D1F00936;
	Sat, 12 Dec 2026 06:44:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797057892;
	bh=JrJ5ODlXK86sF8ex8MKuu2ngDA/k4wWK5y6Ny1q05xQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gHrMFnl0cM1uY6cF3ukxzzfF3zNHNKPClIBJVfnR249/Pqqsv4uhC/duALoaUqsul
	 V4WILKauUVNORiHi9jbeMlmnpUJ+ACRqD36LrhCcM6GL3T81V2S14VHfGnTYr8o5II
	 ZYxpUb/TaCLOnKUDFjpQxwCpb/SgC+2BZjj6NN/c=
Date: Sat, 12 Dec 2026 07:33:26 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
	jonathan.cameron@oss.qualcomm.com
Subject: Re: [PULL] IIO: New device support, features, cleanup and fixes for
 7.5
Message-ID: <2026121218-owl-traitor-1978@gregkh>
References: <20261211191836.71b5314a@jic23-hlaptop>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211191836.71b5314a@jic23-hlaptop>

On Fri, Dec 11, 2026 at 07:18:36PM +0000, Jonathan Cameron wrote:
> The following changes since commit b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f:
> 
>   Linux 7.4-rc4 (2026-11-22 14:57:40 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/jic23/iio.git tags/iio-for-7.5

Pulled and pushed out, thanks.

greg k-h

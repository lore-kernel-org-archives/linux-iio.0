Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912686;
	b=vpGl71qzPSriboxbMeqjqo7/jTtRYxpjt14i5vl5HcYcLl9ouz6Wy6L8qaKBh66943c8
	 1NtqTl6UGSSy4Gb22TpMg4ya4RvcKNoUs6i6T+lQ4XmHTVatu3RraS1HbnGgsL81SbD66
	 CTBGlrmmZVomDN+gxyyaaGHdypFZbFg8qTEdjWIL3Qv/YF81GGLM3pnE3aS9HL/xTfJGc
	 P91eoCbomYmu06AkKmjSCSlH0Z5L+JKFB2J10yQzWeNpvXYPYB+sbUVuAuoLOTnTRRJKa
	 q57AMfTNZeaM8U38wOE3Fw2yrJY4fUxzXbTmBSLnPDhfroWqZdOuV1ReX0QdEUp7rWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912686;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cho6SorrM9Jr0W+wnptA4R5ujVnZJO2amdv/Bdam/2o=;
	b=aqFwdiRgy7nJebeN1pCoW2Eb57CklKQa1CAUvt856MOK0ow8S+uPansz1Wn8J+IiEu4b
	 +DJBvW0vNQtv4/8w+8xnBQrMShHHz1jICwL0Eo76pg8Vy2oi2heg6jX2Mxliu/vTl/16l
	 GM0Bv7j6DBaXTJ/1tUKaFqmDDjJ4Yd4fJ6kbRA+16TX8kq8TmQq8l3wRbgGgy3btDd5ID
	 OFmN7ES0cJkWDQZGfqXfzWBsY9z6WK2Fh2Dg+Czndbmamc99TKMB7h2pUcKw2wnY970LZ
	 h4CdQiETnYdAruBgbGINs4cIB7u480Y8DjSLcpevpnnqk789gZR/n53xCaIZOb2Muww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="wM1xU9f/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16E9C606A335
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 14:24:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wM1xU9f/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 635521F00A10;
	Thu, 10 Dec 2026 14:24:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912685;
	bh=cho6SorrM9Jr0W+wnptA4R5ujVnZJO2amdv/Bdam/2o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=wM1xU9f/xvwAm1vPn3E08zr27+BSaFulDPKe2OTI2+kSCrGyvkdcUawjSJMfdJtRY
	 4baIosrwQqQBo70f9Ka7vQFsA8z3JK31nPZqdk3sLCz0tTAGVRoRhDwNMm5809P+u0
	 oV11s0bV6siAHoqOlqhck3W9WkI/C+TUI1KRmetw=
Date: Thu, 10 Dec 2026 15:16:16 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org
Subject: Re: [PULL] IIO: 2nd set of fixes for 7.4 (or merge window given
 timing).
Message-ID: <2026121002-charter-pavestone-eee7@gregkh>
References: <20261208185937.4bf41458@jic23-hlaptop>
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
In-Reply-To: <20261208185937.4bf41458@jic23-hlaptop>

On Tue, Dec 08, 2026 at 06:59:37PM +0000, Jonathan Cameron wrote:
> The following changes since commit b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f:
> 
>   Linux 7.4-rc4 (2026-11-22 14:57:40 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/jic23/iio.git tags/iio-fixes-for-7.4b

Let's take these for 7.5-rc1.  Now pulled and pushed out, thanks.

greg k-h

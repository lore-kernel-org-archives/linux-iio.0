Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376007;
	b=T/XTCKte5hFR1vsQ6xv5aTVTjFcNxekPLQ9HaVnQjzNwcwMIpER0lrGbmbx+LrG93ewD
	 AwMQXRvs+jc6xwFok7sv+amaIC/qG02q131vyYOvqbV37pPOWaQSRmj9dxpYsrQW6jgA3
	 o5e4GSxkIkwB5V/2koeyPi74mxVKyxomC65cQN584G7ny7cuLQpXrtmjxyllq1PcNPwoZ
	 BmbIv0F0L3oNp3MFFLLe+bkj69CLAUn7FiLFzdsq50PYRMkDV8uW9CZjCTgpgt56X8HxM
	 lQ7wIOwcv/bNoc6L3RENZo7Is9PASpbSY7qjiRTrYRDP1mmG2dqdPfPxpRGEofiTprw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376007;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VjhlBsX8/5ZFTOHenlw5UsGPAyw3HVtK739co3Yg7vE=;
	b=fA1a5LmfbiUnatIquEg7KHg8Xpp7Z87MdNUTHz60PY/SdNWDFHJqu33CmyxWMNFntvMg
	 dFPmPObHensdvZ08FvgjEfi28EzAd8QIezea3YDDLrne5U/SZG1qtXEstR/hyQ8ZdX9uC
	 /x+MdTExHG5nXH2x+38pe5hbhC8sT9cmBu9gxtIESDKM8AMaDKvLpg/SChfhCyZjvrkIv
	 y6IYneItSiseXzHdIX792AwnQ8lPt5NXA4Ezv/6D7xvtxEUoB6/cqxndQ7vkvKRQgCtvW
	 emjLqlo4x/oZ91oyGGBj+4eYIDSpE8Dcj5qIOZysHV8hiGvNIMu1zmiS0SD6ZdqWVvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gMdVVhtg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B553D606A322
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 09:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gMdVVhtg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D00D01F000CE;
	Fri,  4 Dec 2026 09:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796376007;
	bh=VjhlBsX8/5ZFTOHenlw5UsGPAyw3HVtK739co3Yg7vE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gMdVVhtgVAj1n6CCibIfsM7zeo7P/5cvHi4qijpui/XI8+gdKcGNNeJK1Jl7+mkVO
	 4sVGoxXMxWkAetIXmWi+QETvRHS143XBZ7RT820IBVvFfnLuPz7Sk7rvxK2Krf4NQQ
	 zRs4gegIru5QykXeZtBScE0o/1uZ3LBTpMx2J+8g=
Date: Fri, 4 Dec 2026 18:14:42 +0900
From: Greg KH <gregkh@linuxfoundation.org>
To: William Breathitt Gray <wbg@kernel.org>
Cc: linux-iio@vger.kernel.org
Subject: Re: [GIT PULL] Counter updates for 7.5
Message-ID: <2026120434-starring-feminize-9992@gregkh>
References: <20261203170706.631938-1-wbg@kernel.org>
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
In-Reply-To: <20261203170706.631938-1-wbg@kernel.org>

On Thu, Dec 03, 2026 at 12:07:05PM -0500, William Breathitt Gray wrote:
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   git://git.kernel.org/pub/scm/linux/kernel/git/wbg/counter.git tags/counter-updates-for-7.5

Pulled and pushed out, thanks.

greg k-h

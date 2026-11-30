Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029686;
	b=NTOh2zjcSDC6HA0vZuHaZLCh5foYHJZZBoadg6XyMWnVxNunMv2T4eY0Wf5+2ponctsg
	 f1KzDNkTZlE9HTcULHgGdIX8U9iu9rjaAzTUZhmi+qeyYQinvBD9s0Fe+pfOVAbdpGxnY
	 oQYQtzSrNT7vlVIOGfUxw8fv/6nc9PuGBjxZnjFEuSkiFiPyS+zHZxFtbUS+xdn6rjmrb
	 tn2DsNRzUqYA8SbHyx9oDeoVN/GslWZ3frGpwTkAe19YCIKGvCtgkKfNIUP/NhFyiF4yd
	 M8SjhMBpRyK4bINvBP/BWUni4HVpEmNtnqVZYbFJARZgjdE0mnQ0O6dUX54i34Xuivg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029686;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lPG+57SqYfJL2yYUB9Nqu4u/dJMzzUeHHvb5+ZQsi+o=;
	b=y2iFCXwYc3wauxO7B1JBQ1u5j4M0aVLjsJNNogfKWHfk0uzqKRJY35JKhEm7EuFbZ2b/
	 qeBcPOSNiLUhE2J2rFUp/CwKwqD1UnRgpIBN8ZUE3uIcuWzqfiKw4z7iYPPLSysNF+yXB
	 zNHgJDsa+koHeX1qayuiNUCMBWe3t/lBdP6Rkqnu9dv6kdwod56APBOOSC9zORcv2/Qj1
	 Xvfj7gGc2BZdPPiN4imV5/7WBUUnI3oCxwpoDPFT6DuiIApVzmbxdzgz883rOuOBgE6Qg
	 fbzvl8JUEOYfNukR7LKh9Cj22YGlDMJJg+igzmJUEgauU5DaSqCgK1dIoePoSdXxmLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Hk5B/Drv";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FD69606A32C
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 09:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hk5B/Drv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5380E1F00897;
	Mon, 30 Nov 2026 09:08:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796029685;
	bh=lPG+57SqYfJL2yYUB9Nqu4u/dJMzzUeHHvb5+ZQsi+o=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Hk5B/Drvy8iJbaGFU4146VftyUR5kVZRuuaCMzFn7TftrVlYP7BPIM1FWPQIN+YUo
	 1KH2wkQqqOSxccSdILKCngSSnF/BvfdwWQfVvgvNYrgwvFZe/enwCIEUacu6qwS0vN
	 O4/bGR9mNFDJIGq6kGnatHgHwgTK+4AQ+kSZC5bE1ayrXfLVeESQyMCFix/k4Gh0ha
	 7YGJrYicmjKsu4Dx2iw33TNbNDRUiPqXHMv0hgeBw0ZN5rnzR69gHf7JRgIFbsIh8v
	 KjqQ0FLcl93/vRWFNBdc9g+Ja/cWo+YRqgvtKjwQEAgO/m8tUIkDGAtV3e2hYwKh+v
	 YfYvYcywuWgIw==
Message-ID: <9d01aa59-77e9-415f-8bd8-359537cb1600@kernel.org>
Date: Mon, 30 Nov 2026 10:08:04 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH] iio: light: apds9160: Remove duplicate assignment of
 chip->client
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 Mikael Gonella-Bolduc <m.gonella.bolduc@gmail.com>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org
References: <20261130-apds9160-cleanup-v1-1-2328fc0e22f7@gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261130-apds9160-cleanup-v1-1-2328fc0e22f7@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 30-Nov-26 9:00, Oscar Alejandro Sánchez Lucero wrote:
> chip->client is already assigned a few lines earlier in apds9160_probe().
> Drop the redundant assignment.
> 
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> ---

Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts


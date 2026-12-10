Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906516;
	b=qnJZ8ZC23pGN7eSkGMrzPrM11oJjXCn6eobrqVeHirY4ER5rMhwtJelKATDVoW2bcZbk
	 rLvvLlCbpnzVfqawMGuPl93V410HF6vYcn9mzLOSAqYQLoApVtEHWvLHYQNpOs4upRAhO
	 P06e9HbIZJwL8rmD2W1Fz9RWqG89Rl5cxw0Wkr63EIL1cYNp0pnrlWm6XpWrMwW4x+Gsz
	 c3gGebYYKj8Ln3c6ieU9hzc2tMSzsIfej51pL/UIbn65mNtydffUUx5BP6fXqmtInkLK0
	 fHQUwO1OnlMp9xRIcwb7fd25oZgUO+jjMrIEaqG74E0s2uhql+nWGxyCy7LLrErJQwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906516;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=23ml3ycINYIFevoyXsanRO1jXREn9SvBwR5oMxWHGI8=;
	b=g55m5HoWIXVaeelkd0m30Q8finArKkKeI719JcI3VnZ8eXNcoujiWZ6XsN3VKQSZ8Msw
	 uKJVAxlz7WCsJsjLWRBBljNpOS7w4XYyjAJvrsDfQU7NnmfhyDLKKKVllCn6/Pcdi7Vlz
	 moWffWN7Tjt80UmykvRSMOhDJSJTMnuUoB/n9DCqJg0SxZRTnxKkPm4ohMTYA1LxbrIZv
	 JYUUQQDYh9ZMgMbMLLgeMqheN1eLWqp4LLHI0kKjzrZ3zyE2k32ypMgvchhSs81TBvGNr
	 sQ9OmoXsoc3hcYuNs9YuWlICbofkTtQqQ8WCzMWtGjotzlUyrde62uRae6XIAbxaSaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=irvgBU8r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B7D9606A31D;
	Thu, 10 Dec 2026 12:41:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=irvgBU8r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EA051F00936;
	Thu, 10 Dec 2026 12:41:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906516;
	bh=23ml3ycINYIFevoyXsanRO1jXREn9SvBwR5oMxWHGI8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=irvgBU8rEFivev76S/nutgS+pIMWyTVDC4okvhNFjIfdHRnOMWPaQ3gEjbZVsBXRU
	 TMEOBwItaqPvQYt8sGBKI2SxjLA3tO4bCEn6IZfmt2CpPbgR4YDNwfmbkgcviCWtMp
	 yesULpZ+d55zGT5EJhxoU4Ij5CYLjHlXG+YpBP6+XTyVbfi2L8uvvvlxxfQGAekJCq
	 h49Q/sXlqQNoghT/1EL0LdvKP1Aaa+kch4LX/aKuUTGY+Fs0+Z8EcnDn/JrBhrbiG+
	 gxG8fh22C+SRceu5qYG9VJs3eAG0mZALL/oTNDjiCAmKoBZeKd1RuGS/3X8YrQA6Zz
	 PKVsj7XI3Fycw==
Date: Thu, 10 Dec 2026 20:41:52 +0800
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Daniel Balint <dbalint@google.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Lee Jones <lee@kernel.org>,
	Benson Leung <bleung@chromium.org>,
	Guenter Roeck <groeck@chromium.org>,
	Gwendal Grignou <gwendal@chromium.org>, mwojtas@google.com,
	linux-iio@vger.kernel.org, chrome-platform@lists.linux.dev,
	mfd@lists.linux.dev, linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/2] mfd: cros_ec: Load cros_ec_pwrmon on supported ECs
Message-ID: <axqeEA4zaDk4Bt1X@tzungbi-laptop>
References: <20261208115556.3427527-1-dbalint@google.com>
 <20261208115556.3427527-3-dbalint@google.com>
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
In-Reply-To: <20261208115556.3427527-3-dbalint@google.com>

On Tue, Dec 08, 2026 at 11:55:56AM +0000, Daniel Balint wrote:
> Load cros_ec_pwrmon driver when the ChromeOS EC advertises
> EC_FEATURE_PWRMON.
> 
> Signed-off-by: Daniel Balint <dbalint@google.com>

Reviewed-by: Tzung-Bi Shih <tzungbi@kernel.org>

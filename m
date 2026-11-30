Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052394;
	b=O37EKrPVCqGMPjiEma/OLOASTH6T6VgX5B0feMUeVg6x+fCWm497G2DcqqAzzNifue1d
	 FSqx3p6AK3iSvdNYeVJrMMEmmmxnwadMLBFuk/zoj8anIgk3ifHRqtAtWv91cvsCSbOpn
	 pLsHD8R5EnJsZA/xp060eCVNtoXR+nmraTJtFg8Ur68EeANNX2+qsOBVDprzSLXc+n4YA
	 wKU/1ZRD2GkzKbnLWzx3Y9fgxh78dugDlppcR4/I2dHWlFiODp1sj25YJpx7kFPahNStI
	 15w3agE4+Fum7f5Mz8HciiVsSmRXkT35qsNqu2kWGkZMjBz+rlIoR9dxlmftmSQKhyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052394;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=80lw1VjVnyKmB8P4aCEUflIwZPjLR567Luy6nynDOT4=;
	b=RfGkpeZEzx4JqsfnqCwXIvFomORTGslU76itNKNNpUCwPl5+Bd0CqJZ1gfkrB7Zp8rZ4
	 1RCCTOeTr0ObgPlP0jmS71SGPZXKyVVRRePth3OGSgJ5QnNoHz8nMG4RDjSRBiB54Q7fm
	 U++pP5gYnLku6hdK4c9/doPDuGA3nrGMsAJcjwqxt5ORgmL40SWitZnn8uWnitlIuVn7r
	 bqExbtGXoSgbrhr2JTeQdtlb/tKmaj4rD6UvW7MMuZ8ti9woBqDZUsQY7njjr4GKTzMpf
	 MG+8sMy73yWIMmJYGKVQQFxntwuXwxkgZm0qx4VMFCz+SciazYSxVkhJVG0udkjlrjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SC0Knh5g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72CA8606A329;
	Mon, 30 Nov 2026 15:26:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SC0Knh5g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D68A1F0089B;
	Mon, 30 Nov 2026 15:26:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796052394;
	bh=80lw1VjVnyKmB8P4aCEUflIwZPjLR567Luy6nynDOT4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=SC0Knh5g+1a7RpTLo6qnenajHvdAVoYxoX8k9D0e2bD8xbywmdb75O94V1VN7Y/Fw
	 eu4RIT9REhYHL7xmfdrMY4Sg6P4NyiiyWYuwD563giduZUW83XZr6KuoxmS40oszjc
	 naYEzxH6OvP/MmmcVJsAnltjI5bO0s4xEBTbEZXW13Esg+lKNsLLkXbqzbM2K28NVg
	 P2ER7J6sOPFTEd0iZx8c8cvmNEFrRux7S/p758yLyfPcPl3o79OYxB9ZeMjO3F/F9+
	 MjXYVepUd11Tg2yX/wx4hu9wTnbsK0bOjxRwUxGtex2V85KMwHYPsd1UXPLG5T87lE
	 WlceNHQ4UazAA==
Message-ID: <cba0c8bc-d191-4aa3-bfb1-85bda21ae087@kernel.org>
Date: Mon, 30 Nov 2026 16:26:30 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH] iio: proximity: vl53l0x: select triggered buffer support
To: Pengpeng Hou <hppiscas@163.com>, jic23@kernel.org
Cc: dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
 songqiang1304521@gmail.com, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261130123855.73520-1-hppiscas@163.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261130123855.73520-1-hppiscas@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 30-Nov-26 13:38, Pengpeng Hou wrote:
> The VL53L0X interrupt and continuous-mode paths register and poll an
> IIO trigger and set up a triggered buffer. VL53L0X_I2C does not
> select those facilities, so enabling this driver without another IIO
> buffer consumer can leave the trigger types and interfaces
> unavailable during compilation.
> 
> Select IIO_BUFFER and IIO_TRIGGERED_BUFFER to provide the complete
> buffer and trigger infrastructure used by the driver.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 762186c6e7b1 ("iio: proximity: vl53l0x-i2c: Added continuous mode support")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---
Tested-by: Joshua Crofts <crofts@kernel.org>
Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts


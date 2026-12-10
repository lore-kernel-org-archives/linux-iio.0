Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902634;
	b=RavMk7LtOLnsy+/MuQ5xMUufTQFweuB2disBIMW7wjlVb/x8vaSOKLqNbyhtIyYeaw0S
	 GeZV1Ah6jcOTVAhduIS5RmByde76nRtgL0O//io1Kr9NTbP/4czNIpTRBYrv6lbinjVdH
	 90yGj/pMHxJTx68DQgK6NUq5FWqo9Fnge1uOJz73GeNq/LvdHCOlJjCRCnC8tOfrxnHAN
	 BjbxktMx9XQWth6/RlWihRTG1f73JAF0umeiX6jPvTa5eN0si1mBImfyfc9l1tt8ugAlj
	 FP7X3J1L33u5SAo5delsl8E9tLlp23wDwC3Cvq1YLMmio20IdwHLqzSwINtNDnMe9+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902634;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=arVZ38YmuywBA84XYGF6m7LfvUs0ame7mfX37L4dX0A=;
	b=0GGct9N61j0pUw2IvCvYlK1CS5R+GtuPKTWMNdcNVRvoHNRpBe0fUZhfqZZbcTv25YwG
	 qXp8RSzF37Z1zZDHC6zIxe1K30ZfYjoWmdMN4u8b3yw3VGIVJLtOnvz3ravWUc1CINo84
	 7LbTqsfhhwYhLFRVf70CUL0KPrcjQ6c/0Cr1X6iHLzvcIAVbx3BltBMjU0bKmo2Uyhlyn
	 rnADrxfWwTDsBGp9S1kdizDeVpkl+0NETSwj5ZEqziwMj0R5EU0+TaV1rzqum9EOIMjYn
	 tpuhG57bd9aRXBr4G6edMMsI/+Spdo3x2+V+aAP0+K3kviZOF93TNDqMGXwOWN98hfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fmvF0RlC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04B47606A323;
	Thu, 10 Dec 2026 11:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fmvF0RlC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C1C61F00A06;
	Thu, 10 Dec 2026 11:37:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902633;
	bh=arVZ38YmuywBA84XYGF6m7LfvUs0ame7mfX37L4dX0A=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=fmvF0RlCMCUDBh7Bw/mWIsBDMBzwyER3c+MyYq/D6ybk0sOvQ+GlmlAYWC20Q7khs
	 6RDG4MuKnXuRl47N9oH9ljf+eveRkwwGP1ZsOTHp9qtFdGfH7A36nzXg+ekX7H8YFy
	 K/M6QY84YDz3IhlccPpx/NOQxfp4SsQDLSKSRSAbgEJJytLAvj+Dq9nDTT9DMBMCis
	 yIFos/hLoiUXiIahjX0mghwYD5e271BsLlqi5lleOxlfsT+kQ3SN2rZ3+/Vi8r3VoL
	 5peOu7dpuz7Us2HqosSrB8Gr33lVgB1y+2joEYAlxbxSfnPX540SHflemAI83VWhDq
	 ZowcOzbNb3DBA==
Message-ID: <781624b4-d4d7-4d2d-a6f7-667f05c0202d@kernel.org>
Date: Thu, 10 Dec 2026 12:37:09 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v2] iio: inkern: check info in iio_read_channel_label()
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Sean Anderson <sean.anderson@linux.dev>
Cc: linux-iio@vger.kernel.org, stable@vger.kernel.org,
 Siratul Islam <siratul.islam@linux.dev>
References: <20261209-iio-inkern-label-v2-1-93d6bb75ca0a@linaro.org>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261209-iio-inkern-label-v2-1-93d6bb75ca0a@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 09-Dec-26 14:31, André Draszik wrote:
> When a provider is unbound while a consumer driver such as iio-hwmon
> still holds an iio_channel, a subsequent label read through
> iio_read_channel_label() triggers a NULL pointer dereference:
> 
>     Unable to handle kernel NULL pointer dereference at virtual address 0000000000000030
>     pc : do_iio_read_channel_label+0x18/0x70
>     Call trace:
>      do_iio_read_channel_label
>      iio_read_channel_label
>      iio_hwmon_read_label
>      dev_attr_show
> 
> iio_device_unregister() sets indio_dev->info to NULL under
> info_exist_lock, but iio_read_channel_label() passes chan->indio_dev
> directly to do_iio_read_channel_label(), which dereferences
> indio_dev->info without checking whether the IIO device is still
> registered.
> 
> Lock info_exist_lock and return -ENODEV when indio_dev->info is NULL,
> as iio_read_channel_raw() and the other consumer helpers that call
> into the provider's iio_info callbacks do.
> 
> Fixes: 0214b27fc949 ("iio: Add iio_read_channel_label to inkern API")
> Cc: stable@vger.kernel.org
> Reviewed-by: Siratul Islam <siratul.islam@linux.dev>
> Signed-off-by: André Draszik <andre.draszik@linaro.org>
> ---
> Reproduced on a Pixel 6 on next-20261208 with iio-hwmon as consumer of
> the Samsung S2MPG10/S2MPG11 power meter driver (not upstream yet). With
> fw_devlink=permissive there is no device link between iio-hwmon and the
> provider, so iio-hwmon stays bound when the provider is unbound through
> sysfs:
> 
>   echo s2mpg11-meter > /sys/bus/platform/drivers/s2mpg1x-meter/unbind
>   cat /sys/class/hwmon/hwmon7/power1_label
> 
> Without this patch, the label read oopses. With it, the read fails with
> -ENODEV, like reads of the value attributes, and sensors shows N/A.
> 
> The patch applies to v6.18 and v7.0 with fuzz. v6.12 needs a small
> backport, because iio_read_channel_label() has no buffer check there.
> ---
> Changes in v2:
> - Trim the backtrace in the commit message per submitting-patches.rst (Andy)
> - Add a blank line after guard(mutex)() in iio_read_channel_label() (Andy)
> - Collect Reviewed-by tag from Siratul Islam
> - Link to v1: https://lore.kernel.org/r/20261209-iio-inkern-label-v1-1-3058d0c51728@linaro.org

Hi, please wait at least 24 hours before submitting a new version, even if the
difference between versions is trivial.

-- 
Kind regards,
Joshua Crofts


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551154;
	b=ztxKFSuo0ksmXDl6Wv2rxvBRVGeqB5RJAltw3yq43/0xmWr0fZcn1kv6aMGXd409lyap
	 HugkvlCsl+n1qhb4ML7Nlh9I4wCzYGfuCn+58CfZf/IKoP4vm3OhPFA744zdsDrtp4LIO
	 hQ331XkkXFKRd+z/nU4RlKojxbRw9D7DflS/wcm/IkvJwqcJO1dNWOvcgfno765dkkszZ
	 HU7Ei7IWqEz2sdJ/zqivy1Qbs8kxhavKrqof7u8xYkucKfOh3gaff+hdhtF74QoUxWskD
	 8oFCP8uXaSolfHWpXdxQNiCXJNJvG6UawZ/2i6fwFTpfU27GGXrjxCnM9rGAlxzdnKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551154;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RvvarX4wBQlsQfKgUbqAPeG/J12QAdE6XqesYxv60Uc=;
	b=U/qAmQlXD5A4VqVyrH3wjUYV9/TAskIup9b4hnRmR4Zr+Auk9gKWiRKZ4L2TtWno3EPT
	 D3b3aWX7SHrRa7uoOZGYldJs8RO1gWXCGq+8YG1tDCfyTbCHKuZ3tU9YDKrwCExD5nXUW
	 iC1hIXMZWC4W0Hw4/AGHn5ix4ow+Aqjjn3YKZGLXUzIljKOcl3YGLYAC9/GjNMSEOfn5A
	 PVbNuj/oX3YqktU4nJJTf27sU77UpiYZ1qvuyCzijOZOP522nysZDwXLWonc+4cHJ3Xc1
	 I3n3NgswyVfm7NmQyvoH+JkPwCi1vTIWd4RZAyh659x3kXfq7zx6K/MhiLtI71dvhnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=exQWznQx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC554606A31F;
	Tue, 29 Dec 2026 13:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=exQWznQx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6617D1F000D9;
	Tue, 29 Dec 2026 13:32:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798551154;
	bh=RvvarX4wBQlsQfKgUbqAPeG/J12QAdE6XqesYxv60Uc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=exQWznQxYRqx2yWbDP49OWRpUpL9cuwNpp7pqxsbdNN0D+bAjL7p63ACfIoPwIX+G
	 +rLJzGDf9/xdBhPATRYgV0ZyuOfXyapYTe2lInqmPgDN2429/9wPrOjwRE9/b7eEw0
	 lDsOy0U+MAZDETyt8T0l+updOj4ZX1QKMBiCOPpPi7i1LcVdySgalEdRbydt+t1SjS
	 eL+saC5oKUydmMv/k0h669me9faDzv4qeGxytGZjubY59fUJRcUIYSK44okhxTvA4Z
	 1WE+sNTgijNHBmFmMIwEt3x67GtsMlU0d/kSyqJDlE+RMzgREmBN71i+GMObe91c0o
	 niz0zKZVF+3Wg==
Date: Tue, 29 Dec 2026 13:32:25 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Bin Kong via B4 Relay <devnull+0x200kb.gmail.com@kernel.org>
Cc: 0x200kb@gmail.com, Andy Shevchenko <andy@kernel.org>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, David Lechner
 <dlechner@baylibre.com>, linux-arm-msm@vger.kernel.org,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: Re: [PATCH v2] iio: adc: qcom-pm8xxx-xoadc: Assign amux_ip_rsv for
 parsed channels
Message-ID: <20261229133225.5e402e74@jic23-hlaptop>
In-Reply-To: <20261228-lumia-02-xoadc-rsv-v2-1-52a1544a7177@gmail.com>
References: <20261228-lumia-02-xoadc-rsv-v2-1-52a1544a7177@gmail.com>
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

On Mon, 28 Dec 2026 23:55:58 +0800
Bin Kong via B4 Relay <devnull+0x200kb.gmail.com@kernel.org> wrote:

> From: Bin Kong <0x200kb@gmail.com>
> 
> pm8xxx_read_channel_rsv() uses ch->amux_ip_rsv to program the
> ADC_ARB_USRP_RSV reference selection bits on variants without
> broken_ratiometric (PM8018, PM8038, and PM8921), and
> pm8xxx_xoadc_parse_channel() validates the optional "qcom,ratiometric"
> property into local variable rsv. However, ch->amux_ip_rsv is never
> assigned anywhere in pm8xxx_xoadc_parse_channel(), leaving it stuck at
> 0 (AMUX_RSV0) for every channel instead of the channel table default or
> the device-tree override.
> 
> Check for "qcom,ratiometric" with fwnode_property_present(), propagate
> any property read error, and assign ch->amux_ip_rsv to the validated
> override or fall back to hwchan->amux_ip_rsv when absent.
> 
> Fixes: 63c3ecd946d4 ("iio: adc: add a driver for Qualcomm PM8xxx HK/XOADC")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Kong <0x200kb@gmail.com>
+CC Konrad and Dmitry who have both reviewed patches to this driver recently.

Seems fine to me, but good to get an additional sanity check if possible.

Jonathan

> ---
> Base: linux-next (next-20261221)
> 
> Tool disclosure: an AI coding assistant assisted with investigating the
> PM8921 XOADC miscalibration and drafting this patch. The v1 fix was
> verified on Nokia Lumia 1020 (MSM8960 + PM8921) running Linux 6.12.
> This v2 was compile-tested for ARM.
> ---
> Changes in v2:
> - Check for "qcom,ratiometric" with fwnode_property_present(), propagate
>   read errors, and assign the default in the else branch (Jonathan
>   Cameron).
> - Link to v1: https://patch.msgid.link/20261227-lumia-02-xoadc-rsv-v1-1-0950a874fdd0@gmail.com
> ---
>  drivers/iio/adc/qcom-pm8xxx-xoadc.c | 11 ++++++++++-
>  1 file changed, 10 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/iio/adc/qcom-pm8xxx-xoadc.c b/drivers/iio/adc/qcom-pm8xxx-xoadc.c
> index bb86b2f3a..482f4651b 100644
> --- a/drivers/iio/adc/qcom-pm8xxx-xoadc.c
> +++ b/drivers/iio/adc/qcom-pm8xxx-xoadc.c
> @@ -742,6 +742,7 @@ static int pm8xxx_xoadc_parse_channel(struct device *dev,
>  	const char *name = fwnode_get_name(fwnode);
>  	const struct xoadc_channel *hwchan;
>  	u32 pre_scale_mux, amux_channel, reg[2];
> +	const char *prop_name;
>  	u32 rsv, dec;
>  	int ret;
>  	int chid;
> @@ -781,7 +782,12 @@ static int pm8xxx_xoadc_parse_channel(struct device *dev,
>  	/* Everyone seems to use default ("type 2") decimation */
>  	ch->decimation = VADC_DEF_DECIMATION;
>  
> -	if (!fwnode_property_read_u32(fwnode, "qcom,ratiometric", &rsv)) {
> +	prop_name = "qcom,ratiometric";
> +	if (fwnode_property_present(fwnode, prop_name)) {
> +		ret = fwnode_property_read_u32(fwnode, prop_name, &rsv);
> +		if (ret)
> +			return ret;
> +
>  		ch->calibration = VADC_CALIB_RATIOMETRIC;
>  		if (rsv > XOADC_RSV_MAX) {
>  			dev_err(dev, "%s too large RSV value %d\n", name, rsv);
> @@ -791,6 +797,9 @@ static int pm8xxx_xoadc_parse_channel(struct device *dev,
>  			dev_err(dev, "%s invalid RSV value %d\n", name, rsv);
>  			return -EINVAL;
>  		}
> +		ch->amux_ip_rsv = rsv;
> +	} else {
> +		ch->amux_ip_rsv = hwchan->amux_ip_rsv;
>  	}
>  
>  	/* Optional decimation, if omitted we use the default */
> 
> ---
> base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
> change-id: 20261207-lumia-02-xoadc-rsv-a46422a8cd4b
> 
> Best regards,
> --  
> Bin Kong <0x200kb@gmail.com>
> 
> 


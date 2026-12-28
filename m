Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798480358;
	b=QJvPpCCmoaXFl+gMZlKxKRQTvkXcnoEbbHF4fICjc/NpKOocYKTRalhtQ6sx351THSov
	 vu2s2fqwU7sCwIzKwAXJoqQEqJrSRSwv4G80Y7j4ZXVyTc27d/JZaoG9NkuZbl+MFgmpx
	 N9iJ/xKvzKsvJS85pVZv63k9sG75biXol1VTu398McP2n+Oom1HQwbow3U0XF+kCBHQwn
	 YsUYuaJ+6p5ywHVOvSKCD/xQ4cXQLFkLZXk9znxvkXKWTlCHdIA93naZEpA4F9H0HX1B4
	 lciOM/CXqFS3mDnnvCH7dBcM+12zBgP6PeFsUJFd1ADQG5t0jXKi/gaaNA82uNKkFGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480358;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xeHcVTi8dLGTqMxmH3sWuzKDSOW0547aadxeefqaeTc=;
	b=KYiwr147aAiWZ0oOQRyBfsIfAV+jCSVro6OfS1uwPc6UkIdYPrsggVtEvimrzA8t993p
	 ARHJE6q9FsrpE3bQvPjfQhuEIIjyzKLa56+3tn02Lz6qfdLPaPmwe1Wz+YCRHV9Yoe17Y
	 y2VcQbNiGK7bsTKR5GGR/DlmoqiJwXvJH4F2m0zIcLDgPY1i9EEg3iayLqJciZ+3jpDoL
	 vdQlR1+lzN8w/mlxJsq2odUatNTW68BblZTNRePnSy1x996IOrc92PscmsBofEAznGD0V
	 owv0uxwRsq+u/4mdN074495AyD8e5PtFtyXpK/L7y75+jRKNqTo7FI17tkcuV96MMjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fm1vXXF3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D53606A31F
	for <linux-iio@vger.kernel.org>; Mon, 28 Dec 2026 17:52:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fm1vXXF3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CC9F1F000DA;
	Mon, 28 Dec 2026 17:52:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798480357;
	bh=xeHcVTi8dLGTqMxmH3sWuzKDSOW0547aadxeefqaeTc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=fm1vXXF3PWpcZB8s5o6GxZR2vkSDnCapjHgcA0ndIFcB2dQio1+lDz8nfHAZ9JC3r
	 yRchtn4CNYDs1O3P8F4W9O8WuMtvyL+pxuF6xMygKD6UityyF81mOFvIixaJOqgR71
	 1z79EMLThnKSIL3LrF68LfMC09sW/yFQaz5ovXjNigfq2MJtDO0DPepKZ3r/clbDsN
	 BjReMpLesXFTj8dHIRLVuQkOBgIrh2Bas51eN0xQ3/iZaPMWvxqAjQmXgkTBFVuatR
	 O6w0QrQlUJcYo0puyvxmatvpTl1juO8eJJcPFgQhximVxhEAJ/brUG+W8hizV4E/JQ
	 KmYay6cDdp+Uw==
Date: Mon, 28 Dec 2026 17:52:33 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Cc: weidongw@illinois.edu, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Daniel Baluta <daniel.baluta@nxp.com>, linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: light: rpr0521: Drop runtime PM reference on
 enable failure
Message-ID: <20261228175233.0ecd8d2f@jic23-hlaptop>
In-Reply-To: <20261223-kbug-l3371-v1-1-d0964f98d107@illinois.edu>
References: <20261223-kbug-l3371-v1-1-d0964f98d107@illinois.edu>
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

On Wed, 23 Dec 2026 16:07:27 -0600
Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org> wrote:

> From: Weidong Wang <weidongw@illinois.edu>
> 
> rpr0521_set_power_state() returns the error of rpr0521_als_enable() or
> rpr0521_pxs_enable() while still holding the runtime PM usage reference
> it took, and the callers do not drop it either, so the sensor no longer
> runtime suspends. Drop the reference on both error paths.
> 
> Found by a static analysis tool.
> 
> Fixes: 484c314b90ae ("iio: light: rpr0521 on-off sequence change for CONFIG_PM")
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>

Sashiko had some interesting feedback on this one. Whilst this deals with
runtime PM, potentially more rollback should be done. I think the result
is that we end up with a sensor enabled that we don't expect to be which
is generally fine (bit of power wasted in an error condition is not a thing
we need to deal with!)

Anyhow I want more eyes (including yours!) on that feedback before I merge
this. Please take a look

https://sashiko.dev/#/patchset/20261223-kbug-l3371-v1-1-d0964f98d107%40illinois.edu

> ---
> Based on fixes-togreg; conflicts with 1db85726b2e8 in linux-next, which
> de-indents the same block. The resolution is the same two puts.
> 
> The fix and the changelog were drafted with AI assistance (Claude Code,
> with a second review by OpenAI Codex), then reviewed by the submitter.
> 
> Testing:
> - Compile-tested on x86_64 (allmodconfig, W=1):
>   drivers/iio/light/rpr0521.o; no new warnings.
> - checkpatch.pl --strict: no errors or warnings.
> ---
>  drivers/iio/light/rpr0521.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iio/light/rpr0521.c b/drivers/iio/light/rpr0521.c
> index 7d82efc31f3a..4d55fccbe645 100644
> --- a/drivers/iio/light/rpr0521.c
> +++ b/drivers/iio/light/rpr0521.c
> @@ -372,15 +372,19 @@ static int rpr0521_set_power_state(struct rpr0521_data *data, bool on,
>  		/* If _resume() was not called, enable measurement now. */
>  		if (data->als_ps_need_en) {
>  			ret = rpr0521_als_enable(data, RPR0521_MODE_ALS_ENABLE);
> -			if (ret)
> +			if (ret) {
> +				pm_runtime_put_autosuspend(&data->client->dev);
>  				return ret;
> +			}
>  			data->als_ps_need_en = false;
>  		}
>  
>  		if (data->pxs_ps_need_en) {
>  			ret = rpr0521_pxs_enable(data, RPR0521_MODE_PXS_ENABLE);
> -			if (ret)
> +			if (ret) {
> +				pm_runtime_put_autosuspend(&data->client->dev);
>  				return ret;
> +			}
>  			data->pxs_ps_need_en = false;
>  		}
>  	}
> 
> ---
> base-commit: 440601bacbd62b066707d2ed517be311be9874d0
> change-id: 20261223-kbug-l3371-505c3dc69e09
> 
> Best regards,
> --  
> Weidong Wang <weidongw@illinois.edu>
> 
> 


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422090;
	b=fskiZvaPgIQvAfZQBPgVIUGT3dJcfPLvcJxJBfH1Xpof79DK+vR8YbVK1VlrQPmxW/6A
	 VkJoos828KlYY5v+I8pVrh9RvZt0N24gcNiEAb+SR0HNrIIQlhcK1VwyHR22b5LfxiiLi
	 3kKAu0AzN8jq+253eOWmnmyAzT4QGy3Y98MXg9S8RoNWar78QWMxSMz3PUh9IOxrLeO2V
	 Wha3yHeO0WDPfRK4h/B741UyISOtEZ/AD05kCMvaojv+rHADBXTnTeQe9MvB+n1YfTUPO
	 720JJUt9x7ifsJoNL3M7JM5GyjLBSZTRv1O41YrkiwSJ9vyHVK1PIFdC+IkBJfwHv3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422090;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=K6LT+GkbW9clJvNByXZIVWt7fgfp3KNQTHHLR0lz2hE=;
	b=T5Qno2ivHZXOJZtZ+KUiP+HJbjLNcsUaTaMfzHvwzOlJTUl70JdNdznyX+z2/YtAURSV
	 ON0Thg025mBLNrvX6o/2Sjn0EvFTnHQ/1yoXnbSOIqVeFtA/Um36/lHDQZA/SxdlAELkc
	 O+zfYsc1t+vKEVoqgwiacmm4GyGIWk1MU2sbYHsA78y+qU6vZF002x1DDr/ymhTd85LzZ
	 CErUfN3FhKYHR35J5rTxbX/Vytm6EtOOFltU6QPrbrZu0oQOTFy1bgOAdZlDVq7KXjZ6r
	 5PuG1Jk42F+S1HMkocQM8tZJjYuNWY6Cq6KI/8gBVadYw9uJfXypAJ5PW7sONyFsXiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGr3MqK8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72AA3606A32C;
	Fri,  4 Dec 2026 22:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGr3MqK8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 552281F00936;
	Fri,  4 Dec 2026 22:08:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796422090;
	bh=K6LT+GkbW9clJvNByXZIVWt7fgfp3KNQTHHLR0lz2hE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QGr3MqK8Z6/IhSg74HeG5CumYjLOW92PtyxN4bQHADZgJCEVCxBC3ArojqVUTlx1+
	 mvanmUSvebR6pqqr+Ng7MXIPlQeg8B6h7VbTDew5QlulTu1fMVlhK/eafvv6608ly+
	 UDc498Yv4yVKb7fcwwDDmkrLIdFm/npF7sK0ZP+SgsjbuwuSLJKmMRrKP+oMJ0j5MX
	 qj0dNCqGF2+L37tt4SPUDlCSChUKvftoiFNU0GVUpVe6gzWi+NLbwTwXSRNpa8n3g2
	 ueN5yCKAyi4kRati7AS7fFW/896hb2GgI4pl/JS15jgQfLlb8rAxD9hAo/GiLaEtFX
	 GpfPtBLKDmWjw==
From: William Breathitt Gray <wbg@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	linux-iio@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Subject: Re: [PATCH] counter: rz-mtu3-cnt: Abort probe if clock enable fails
Date: Fri,  4 Dec 2026 17:08:01 -0500
Message-ID: <20261204220803.691569-1-wbg@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179598033975.2.6271980880185966626.pattern-ext-107.15@gmail.com>
References: <179598033975.2.6271980880185966626.pattern-ext-107.15@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2112; i=wbg@kernel.org; h=from:subject; bh=iyR1xUQhh0dzcWZJcIur46yzsmSHpYOCoPD7FAtTRus=; b=owGbwMvMwCW21SPs1D4hZW3G02pJDNnClusdZXUNG4/W2z6z89K5GnC+yCVoopPZytm8nX+/t c67Fru9o5SFQYyLQVZMkaXX/OzdB5dUNX68mL8NZg4rE8gQBi5OAZgImwLDP/NH67SyWf+cUv5w dfHV7uvaDwPYdaP2Ccj91y856Piw0pThr2S1q2b5qwd3157feMqrb2FwduXF+Plym87z7vBh22d ewAgA
X-Developer-Key: i=wbg@kernel.org; a=openpgp; fpr=8D37CDDDE0D22528F8E89FB6B54856CABE12232B
Content-Transfer-Encoding: 8bit

On Sun, Nov 29, 2026 at 07:25:33PM +0000, Jiawen Liu wrote:
> When the RZ/G2L MTU3 module clock has no active enable reference,
> clk_prepare_enable() can reach the CPG gate callback and return
> -ETIMEDOUT if the gate fails to report enabled.
> 
> rz_mtu3_cnt_probe() ignores the error, marks the device runtime-active,
> and registers the Counter. Later Counter operations can access registers
> while the clock may still be off. Probe error handling or runtime suspend
> can also release a clock reference the probe never acquired.
> 
> Return the error through dev_err_probe() before setting up runtime PM or
> registering the Counter. clk_prepare_enable() rolls back the prepare
> reference on enable failure, so only errors after a successful enable
> need the existing clock cleanup.
> 
> Verification included source review,
> an arm64 RZ/G2L driver object build, git diff --check, and checkpatch.
> Runtime and hardware reproduction were not performed.
> 
> Fixes: 0be8907359df ("counter: Add Renesas RZ/G2L MTU3a counter driver")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  drivers/counter/rz-mtu3-cnt.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.c
> index 7bfb6979193ce..c8050ccb7ae98 100644
> --- a/drivers/counter/rz-mtu3-cnt.c
> +++ b/drivers/counter/rz-mtu3-cnt.c
> @@ -861,7 +861,10 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
> 
>  	mutex_init(&priv->lock);
>  	platform_set_drvdata(pdev, priv->clk);
> -	clk_prepare_enable(priv->clk);
> +	ret = clk_prepare_enable(priv->clk);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Clock enable failed\n");
> +
>  	pm_runtime_set_active(&pdev->dev);
>  	pm_runtime_enable(&pdev->dev);
>  	ret = devm_add_action_or_reset(&pdev->dev, rz_mtu3_cnt_pm_disable, dev);
> --
> 2.34.1

FYI, this section of code is being refactored in another patch. [^1]

William Breathitt Gray

[^1]: https://lore.kernel.org/all/20261201220257.647022-3-cosmin-gabriel.tanislav.xa@renesas.com/

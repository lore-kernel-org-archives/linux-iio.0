Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420410;
	b=XAVuD5SfPo8nadS+XlnYAfn99EdTxP6ZToEyRrKwabDlx2Df9V6mw9/T3eQUGZz6ZtC7
	 BkyKUxSP0xrBvxY0CqdLNyg5Ah+OgLtNWXm0EZ2rXXnuLEs57OQdTbGwdm37AvG1ZCzgJ
	 yRjnmMmLQVzGK/Zn34/a3CO9LhASBEKwu1DOUypecQ3VeDwjXxbxbt+63YP5krPZ+DBK+
	 i7rmxtOvrZYoIgeterRKkqeK4I502rOYYaORBIWc4EzG/JhrQCeugoK0S6sgoFZzS4XA/
	 MkiKA1q1s6PXWMIXMessYsrlDkEv3R/EL5UrC15ifmti5Us6PjyEhA6R3cbsc5yZoUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420410;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=i7vZvb99+FRkr9aN4nergsB5nqwUkzRUE8qvBMZ+14U=;
	b=wNn5GU0fefsTmr3ZdZ/7j1fZoiIpH6t7z6AGr2ysVMGnjAzgqPRsVygOSSwJJdCLIE83
	 ekWmpkAvilhAPJb26Sb9jkwNkuOQGcasj++fNNKgyW/QqueQq4Fo31WuDrD4/EB6Opoc9
	 ionMUOTn/zvvSKqYL4YIszECAK45YAmq+llfilHbrJ44JZPLbQLyTj6bE9VIW9s6ec20k
	 RoEkq9GL878KrcnVrn2Ppa0sUR3lHr64YmU/y36v+CNTeL/WE9xY185n6TWgQpdXmPxkr
	 OSIVC0/sb895tKDP6t7/5m+BuCd9Zj8x98cIpQRDSw6bmgmDvLWvvH7j3xFhR2f5SQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YZPMqJ/Y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9140606A680;
	Fri,  4 Dec 2026 21:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZPMqJ/Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1C9A1F00936;
	Fri,  4 Dec 2026 21:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420409;
	bh=i7vZvb99+FRkr9aN4nergsB5nqwUkzRUE8qvBMZ+14U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YZPMqJ/Y76Mzq0sb0eVS1Vwz7qyrM0ONqUGup9XWH6IWmBSQC6geC5/fqmOXw8bwv
	 kmqyuB+QabxOQNDmggZv9Ma5NpxZHxtjnf+nJUO8uLBZMzCBgAO6msoSDwT10f2hcp
	 iKRgLw3JbzOEJNSXHvNW0pALbRv6o6uSX0bvWwUnKX3uv53quvVQcFnRbXwl+JwqLO
	 MNvyJMYusi011n52EXk3cpCEbOIFyDyPOuDPhZKFAy91YHA9TiUrIz28UhjxierhG5
	 VhCbogqgAMEPaXCK2PrcT9DyMxT1FFrfwlVu1c4nPnpo3tc3et57y7JsEj/+tlsmou
	 9kZWw6ag8WHag==
From: Bjorn Andersson <andersson@kernel.org>
To: Linus Walleij <linusw@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Christoph Rudorff <chris@rudorff.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: (subset) [PATCH v5 0/3] MSM8916: improve gp2ap002 proximity sensor
Date: Fri,  4 Dec 2026 15:39:36 -0600
Message-ID: <179642032015.1328189.16713670076198738038.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261106-iio-light-gp2ap002-v5-0-070631a7252c@rudorff.com>
References: <20261106-iio-light-gp2ap002-v5-0-070631a7252c@rudorff.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit


On Fri, 06 Nov 2026 10:33:25 +0100, Christoph Rudorff wrote:
> Samsung J5 is equipped with GP2AP002 proximity sensor.
> Unfortunally the driver wasn't working, no irq received.
> 
> According to datasheet page 8 "Recommended external circuit",
> it got tree pins to supply: vio, vdd and vled->leda.
> 
> It missed to power up the LED.
> 
> [...]

Applied, thanks!

[3/3] arm64: dts: qcom: msm8916-samsung-j5: Add proximity sensor
      commit: 21003f56f6e6bda6bf7e172563876bc36eb2e41e

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>

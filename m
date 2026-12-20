Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773534;
	b=T+XPql3JEMK5g4ktqsZ+mOX7fBvsb74W5yNkibFRr9c1vbj8/sr1EzZvF1NL3XDz+J7K
	 6S+xwjruIWPKGMBcEkwnxkXX48X9V3hvrlWnl8Kg82DGLhEYfQ+wBn6n2doDy0ibS1+Um
	 nCbW7tqPBP7HmvpYgkzmAKlEBY8npEcQHxCCP2otRpJS7GvdzYFd43U6UxujrI5uROJI6
	 F7+ciFiEbZJMcbKv87x2otFoAf1s9TiOXtUMazKqv+OxxV5RzNijfAAPm2hL8lEZSh9Wc
	 +JfowLHKNKtcOUiGU5kjLJ0cpsXw8Z2PlpMCdMz+FFCey7taE1YwMepzm7pt/pc5h7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773534;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZyyJ/NQ+qwwK/h9UCyJMB4dldVOtJ5VelD0URjyN7Qk=;
	b=E7GbyPrlz8fTe9txbvS5MHurxwZ2kD4W2rzHpNE3b48pdUUmzIaIEX7VpTGWvcyqFRrn
	 G7LsyHZKijxpIvFkKhW3HdsJlYCEXpX+2JLzKkM4ofnBK40N3hkR8CUvNRCcVIGB5k8va
	 NuYugEucE6urw/Qo6gzNJKEtxoVbXGwkdSkEKEhunfTahTFQ23T2Y6ldU8Rud17eyWMVS
	 r5Sfy/PNbt+WoRwnECBYaEPYG70MlhVa6kNoIMsgKoQm79s2z7KeRmJcmqxkHKp7rIoJ/
	 JAIROybQaosaRjGlbCKzxYyHczHkMjeneK9lvaDONh1P1pIPlaFoov0Mez0vHD2Sh/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bGelIoSO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CBD8606A31A
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 13:32:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bGelIoSO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08B9C1F000D9;
	Sun, 20 Dec 2026 13:32:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797773534;
	bh=ZyyJ/NQ+qwwK/h9UCyJMB4dldVOtJ5VelD0URjyN7Qk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=bGelIoSOi9QwxbRHmzGxfSCkFiBu0yrvMBt2Q4isSl7G1tqaJb3eZ2T5jLWk9PCMH
	 uyAYpzsYi5iQ9g1FT/aguBU9++k7DmA/oVrfcyc+HmOU2iJImjDRhq+K0/45gIdBjX
	 wrracFNyJOdju7sdqiwUAVbPuJyNHv4RcIsEBPR+mMCzmoQ8kDmmbeNya7ovJdfWR5
	 EGkB35gbnkj0up74MA20hbhLhbaiVCvxOJl+DmlX2cEf7kpewkB9X7G346Bbu8AxLz
	 TUGFV+7RweG+QASxz9cIQ+tS++s9JIsHCeagHXyQp3GNil65wYKyPx7zDm7DApa2OR
	 Hlo4JcDK5+2RQ==
Date: Sun, 20 Dec 2026 13:32:09 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Qian Xiao <heyheyco@gmail.com>
Cc: linux-iio@vger.kernel.org, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Andrea Collamati <andrea.collamati@gmail.com>
Subject: Re: [PATCH v2] iio: dac: mcp4728: Update cached channel data only
 on success
Message-ID: <20261220133209.456ebce6@jic23-hlaptop>
In-Reply-To: <20261220072708.3690592-1-heyheyco@gmail.com>
References: <20261220072708.3690592-1-heyheyco@gmail.com>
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

On Sat, 19 Dec 2026 23:27:08 -0800
Qian Xiao <heyheyco@gmail.com> wrote:

> mcp4728_write_raw() mutates data->chdata[] before
> mcp4728_program_channel_cfg() sends the I2C transfer: IIO_CHAN_INFO_RAW
> assigns dac_value directly, and IIO_CHAN_INFO_SCALE updates ref_mode and
> g_mode via mcp4728_set_scale(). If the I2C transfer fails, the software
> cache retains values that never reached the DAC. Subsequent readbacks
> report the failed value, and powerdown exit, EEPROM store, or a later
> write to the other attribute on the same channel will program that
> uncommitted value into the chip because each Multi-Write frame carries
> all channel fields together.
> 
> Pass the target mcp4728_channel_data into mcp4728_program_channel_cfg()
> so mcp4728_write_raw() can stage updates in a local copy and commit the
> modified fields to data->chdata[] only after the I2C write succeeds.
> This matches commit 098a4c37dc88 ("iio: dac: mcp4725: Update the cached
> DAC value only on success").
> 
> Fixes: 7b24a034ad90 ("iio: add MCP4728 I2C DAC driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Qian Xiao <heyheyco@gmail.com>
Sashiko correctly (I think) that there is a concurrency bug here that the
reordering opens up even when there are now errors.

https://sashiko.dev/#/patchset/20261220072708.3690592-1-heyheyco%40gmail.com

Other than needing the suggested locking this looks fine to me.

Jonathan

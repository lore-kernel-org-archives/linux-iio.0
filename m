Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797194528;
	b=rVGEwAcMdD+vkI8wlk4Ys9oFVJWdyPLBuo7Pvj9u3ffbuPwHUl52JwRtVomAA8A5DuIG
	 Jsf1q0tUW5cimNommP+CU23qeTHouLqxGeAYsSjcEpoYH7yuF3/ceXvfJ7VQ6Fz6oAOv9
	 I9kPBiUqqsvJbXo/m3F305OpZNCqz0JHs8cUm8F4m+OpKNCovOfYTWMcv+oJiZlEtppIl
	 +SfO0d4jZdGNLA3gmKXqjsJw7gA2y3NDqPitODjFJTZGsWhYgU0RXUP/eSWI33MlmwHQx
	 UMMlsHlzCkSmIDhdL6L+4B3NbjDBJ08n6GSypCyRzDE63zMynQ9PjqUBKSxL2yPRyUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194528;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=iqARHmvNGl9g/EW0kWxq+QRAZMVy2Ko2ti20lNg0r/w=;
	b=p6qG5tNpliL5AmRAvZpXM5MBBXGDX5GdAmEnhPnXiHCILusTqwbRn/upYD/6ene2DF4T
	 djvibBNzXY29G/U6Nc6DAPTGeYruIpB7cp+BulybWQZmi2NSn+3n8fB9EWjbslNGsVZX6
	 fmkn+RyksTEvSnuoL7hs2AZn8NgojXX51oKRH3g2XPUNi33+e5Q+ucqcR39RJufFVSFGB
	 WGLVnY81lsM+z5/yhg5mlW8JtmBk1Lu7LSPp0KplX9naflVqMASkrIIU0vNgirOxXfnbh
	 LEWr2dWLk53/j2E1TzxBurwB07TACnwduOWDCU8p1/iKngfVuX5ZukJsjo3acwN9p/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WTomuGNw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BC1E606A31D
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 20:42:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WTomuGNw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 310821F00936;
	Sun, 13 Dec 2026 20:42:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797194528;
	bh=iqARHmvNGl9g/EW0kWxq+QRAZMVy2Ko2ti20lNg0r/w=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=WTomuGNwQ5A24Dp5orVHrG+ONy0umEG9tPPmkz3pBYH+kqkntXZVpAEmAp+dKNnK/
	 YHxz0A/REz2P02RI9fREx39tzt2fDcHun9AT3LO61c8Mk8lScOHnPSN2AAItTxzGP0
	 6hadw4ungDBcPfZJRujnoR9UZwUJkABeTatMurY6DxVFaBLbmhYAmXB658U6Kc9xjh
	 CKW7s+wxNCRsYHk0z4jMnhENwMXW8f0yzUp9xwDQVaKiVHXxxdfqJpAV4V5RMCI3TH
	 /RQB2vc7XI7QN7MQboJfeyKbtSSf8guH0gYfBQAt5/rmYSQ7tr8lNBY8fMF62b6JcM
	 VLJMwsF7J+12g==
Date: Sun, 13 Dec 2026 20:41:15 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>
Cc: <linux-iio@vger.kernel.org>, <dlechner@baylibre.com>,
 <nuno.sa@analog.com>, <Michael.Hennerich@analog.com>, <andy@kernel.org>,
 <joshua.crofts1@gmail.com>, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v2 1/2] iio: temperature: max30210: drop stale STATUS
 flags before enabling a source
Message-ID: <20261213204115.03a8ee58@jic23-hlaptop>
In-Reply-To: <20261210105021.426-1-johnerasmusmari.geronimo@analog.com>
References: <20261210105021.426-1-johnerasmusmari.geronimo@analog.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Thu, 10 Dec 2026 18:50:20 +0800
John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com> wrote:

> STATUS latches the A_FULL, TEMP_HI and TEMP_LO flags whether or not the
> matching source is enabled in INT_EN, and is cleared on read. A flag
> that was latched while its source was masked stays set, a stale A_FULL
> even survives a FIFO flush, and is then serviced together with the next
> real interrupt. That can push a spurious threshold event right after a
> threshold event is enabled, or make max30210_fifo_read() read a full
> watermark from an almost empty FIFO.
> 
> Move the STATUS handling of the interrupt handler into a helper that
> drops the flags of sources which are not enabled in INT_EN and services
> the others. Use it in postenable() before the autonomous conversion is
> started and in write_event_config() before a threshold event is enabled,
> so a stale flag is cleared before its source is enabled.
> 
> postenable() used to skip the STATUS read when a threshold event was
> already armed, so that it could not swallow a pending TEMP_HI/TEMP_LO
> flag. The helper pushes those events instead, so the read is now always
> done.
> 
> Take st->lock in the interrupt handler so that the STATUS handling of
> the handler, postenable() and write_event_config() cannot interleave.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/patchset/20261125025425.1176-1-johnerasmusmari.geronimo%40analog.com
> Fixes: 748813403868 ("iio: temperature: add support for Analog Devices MAX30210")
> Signed-off-by: John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>
Both applied to the fixes-togreg-for-7.5 branch of iio.git that I just dragged
forward to be on char-misc/char-misc-next.


> ---
> Changes in v2 (v1: https://lore.kernel.org/all/20261207072449.840-1-johnerasmusmari.geronimo@analog.com/):
> - Credit sashiko with Reported-by/Closes tags instead of a sentence (Andy).
> - Let max30210_service_status() return irqreturn_t again, as the original
>   interrupt handler did, so the handler is a plain return of the helper and
>   the diff is smaller (Andy). The callers that only want to drop stale
>   flags ignore the value; a failed read is logged and the register writes
>   that follow report a dead bus.
> - Not changed: lockdep_assert_held() stays as in max30210_autoconv_get()
>   and _put(); __must_hold() would need the state pointer as a parameter
>   while the helper gets it from iio_priv().
> 
> Follow-up to the MAX30210 series, now in the togreg branch of iio.git.
> Applies on top of togreg (3d5fc6629ce1).
> 
> Tested on a real MAX30210 (Raspberry Pi 4, 6.12 based vendor kernel, no
> KASAN or lockdep); this version is only build-tested against mainline.
> A test that latches a stale TEMP_LO or A_FULL flag while its source is
> masked and then arms the event or starts the FIFO fails on the applied
> driver (a spurious threshold event, or a FIFO read of a full watermark
> logging "Invalid data") and passes with this patch. Also run with this
> patch: the FIFO stream with a fresh first sample, the watermark clamp,
> threshold events in both directions, 50 buffer enable/disable cycles,
> the buffer enabled with events already armed and the other way round,
> 20 and 60 rmmod/insmod cycles with interrupts firing, 20 s of toggling
> events, thresholds, sampling frequency and the buffer together, and 15
> removals under that load.
>  drivers/iio/temperature/max30210.c | 39 +++++++++++++++++++++---------
>  1 file changed, 27 insertions(+), 12 deletions(-)
> 
> diff --git a/drivers/iio/temperature/max30210.c b/drivers/iio/temperature/max30210.c
> index 5f704bf9a8480..aa4b8ecc1e980 100644
> --- a/drivers/iio/temperature/max30210.c
> +++ b/drivers/iio/temperature/max30210.c
> @@ -228,20 +228,27 @@ static void max30210_fifo_read(struct iio_dev *indio_dev)
>  	}
>  }
>  
> -static irqreturn_t max30210_irq_handler(int irq, void *dev_id)
> +/*
> + * Read and clear STATUS and service the flags that are enabled in INT_EN.
> + * Flags of sources that are not enabled are dropped: STATUS latches them
> + * whether or not they are enabled, so reading it before enabling a source
> + * discards a stale flag. Read errors are only logged here; the callers that
> + * enable a source go on to write the device and report a dead bus there.
> + */
> +static irqreturn_t max30210_service_status(struct iio_dev *indio_dev)
>  {
> -	struct iio_dev *indio_dev = dev_id;
>  	struct max30210_state *st = iio_priv(indio_dev);
>  	unsigned int status, enabled;
>  	int ret;
>  
> +	lockdep_assert_held(&st->lock);
> +
>  	ret = regmap_read(st->regmap, MAX30210_STATUS_REG, &status);
>  	if (ret) {
>  		dev_err_ratelimited(&indio_dev->dev, "Status read failed\n");
>  		return IRQ_NONE;
>  	}
>  
> -	/* STATUS flags are set whether or not they are enabled in INT_EN. */
>  	ret = regmap_read(st->regmap, MAX30210_INT_EN_REG, &enabled);
>  	if (ret) {
>  		dev_err_ratelimited(&indio_dev->dev, "Interrupt enable read failed\n");
> @@ -274,6 +281,16 @@ static irqreturn_t max30210_irq_handler(int irq, void *dev_id)
>  	return IRQ_HANDLED;
>  }
>  
> +static irqreturn_t max30210_irq_handler(int irq, void *dev_id)
> +{
> +	struct iio_dev *indio_dev = dev_id;
> +	struct max30210_state *st = iio_priv(indio_dev);
> +
> +	guard(mutex)(&st->lock);
> +
> +	return max30210_service_status(indio_dev);
> +}
> +
>  static int max30210_reg_access(struct iio_dev *indio_dev, unsigned int reg,
>  			       unsigned int writeval, unsigned int *readval)
>  {
> @@ -397,6 +414,9 @@ static int max30210_write_event_config(struct iio_dev *indio_dev,
>  	 * of whether the FIFO buffer is also enabled.
>  	 */
>  	if (state) {
> +		/* Drop a flag latched while this event was masked. */
> +		max30210_service_status(indio_dev);
> +
>  		ret = max30210_autoconv_get(st);
>  		if (ret)
>  			return ret;
> @@ -606,21 +626,16 @@ static int max30210_buffer_preenable(struct iio_dev *indio_dev)
>  static int max30210_buffer_postenable(struct iio_dev *indio_dev)
>  {
>  	struct max30210_state *st = iio_priv(indio_dev);
> -	unsigned int status;
>  	int ret;
>  
>  	guard(mutex)(&st->lock);
>  
>  	/*
> -	 * Clear a stale A_FULL so it cannot fire on the flushed FIFO. With
> -	 * no autoconv user no threshold event is armed, so STATUS holds
> -	 * nothing worth keeping; otherwise leave it for the IRQ handler.
> +	 * Clear a stale A_FULL so it cannot fire on the flushed FIFO. A_FULL
> +	 * is still masked here; pending threshold flags of armed events are
> +	 * pushed as events instead of being lost.
>  	 */
> -	if (!st->autoconv_users) {
> -		ret = regmap_read(st->regmap, MAX30210_STATUS_REG, &status);
> -		if (ret)
> -			return ret;
> -	}
> +	max30210_service_status(indio_dev);
>  
>  	ret = max30210_autoconv_get(st);
>  	if (ret)


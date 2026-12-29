Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570051;
	b=E/HVjn7Cvc5HPo4Rzgn3UNg4An1sCOo/8tcP4qxuXlg6n3aJK6jjSL/Ngwr+GkITXY85
	 Dto3ks6Ho2rJn8gdkMtozpbVOG6Idr8MNv8aWcOPDczTz7UQXyBpywi0dk0/2DyooJ45H
	 ns/y0inRA44IzELBGD1Gcuit7ZzBor9OzaeMHREOrBIZBZLyzmRhCdrbfK9FIJRc3KPhE
	 39r9XXWFBXpQq+zILBY8ZVWYBWYGNUY4XXPn4+wYkMHInj0KETOkMU41OthTpZq6cES32
	 r2pD5YCQYppG+Xy80jWN8bpHXNwRjl4TFWA9KA+NlLB92T11d3yZOo16e2qUC/c5UPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570051;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=d951O/wkkRnmW5SGXLAIz/iSkhgyvb01dCQMU0WwjmM=;
	b=XmVefL7kRfBFV2353yplwG2+NikxJhqsd9co5ZnBEGYHneHT/OQCjRkUrUSa7FfUowzs
	 1SeenAS17Wtrx2XiBUKXqzACo9KelThA4vhDsWk7bMCqCV/9TC6ScsaHlD/UE+QNs9y0A
	 yDBZBZLu48xDxdrdhD6/t8mf9zQgzKKflkcNUXJGpnCXzfUPkWtR95kkWExrgmf7MkGtI
	 b1/BNMBGThfJ5l55kqG1GmlPfkhebsMNDm+rH8HiVSDgYw8pgdCeieQUa4tyBbAX2uZnT
	 7geymDWzfEYncA7pPEXrDhoaazAoenzpURMVSylnRyIl7FJX4OLpoXyb7JSwKgj+Lzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MlSFTsRm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C408606A31F;
	Tue, 29 Dec 2026 18:47:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MlSFTsRm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCC201F000DC;
	Tue, 29 Dec 2026 18:47:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798570051;
	bh=d951O/wkkRnmW5SGXLAIz/iSkhgyvb01dCQMU0WwjmM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=MlSFTsRmH5vJRT9YWc7WcXVNWptIpplm1BDhn21HPnN002YWobUsIx9/JQlwKvmZ5
	 Jycc8gbOLnUfvO/xnf1cjvFNRNUSAov5abkM15VcxZbTRjZFUSlzSu/vCVIy/YZuln
	 KDxRBhQcCz7sqdDeDaI6D5yPqis5eb3ZhIuIU5h64i6ZOQUSvBz6pqo2fPvpK6MpNw
	 QXGwNN63EPAH3bNdyE6GxBmTwJWP6sRmoOgJ/B8OyqoaFvZ8m5n4U5w/Qw767D3Faf
	 dHICma/9GX0jFto3/RszHQe4IYcRCk/f6R0492jdGm8zLJJJn1/ueGjWLKbhpSyDur
	 1BRsWinAzGWOQ==
Date: Tue, 29 Dec 2026 18:47:19 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Rodrigo Alencar via B4 Relay
 <devnull+rodrigo.alencar.analog.com@kernel.org>
Cc: rodrigo.alencar@analog.com, George Mois <george.mois@analog.com>,
 linux-iio@vger.kernel.org, linux@analog.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Michael Hennerich
 <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH v2 11/11] docs: iio: add documentation for the admv1355
 driver
Message-ID: <20261229184719.00a322da@jic23-hlaptop>
In-Reply-To: <20261221-admv1355-driver-v2-11-c8e081967204@analog.com>
References: <20261221-admv1355-driver-v2-0-c8e081967204@analog.com>
	<20261221-admv1355-driver-v2-11-c8e081967204@analog.com>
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

On Mon, 21 Dec 2026 10:16:06 +0000
Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org> wrote:

> From: Rodrigo Alencar <rodrigo.alencar@analog.com>
> 
> Document the ADMV1355 driver: the channels and their attributes for the
> inputs, the LO and mixer, and the RF output, and the lookup tables,
> including the firmware formats used to load them and usage examples.
> 
> Signed-off-by: Rodrigo Alencar <rodrigo.alencar@analog.com>
> ---
>  Documentation/iio/admv1355.rst | 556 +++++++++++++++++++++++++++++++++++++++++
>  Documentation/iio/index.rst    |   1 +
>  MAINTAINERS                    |   1 +
>  3 files changed, 558 insertions(+)
> 
> diff --git a/Documentation/iio/admv1355.rst b/Documentation/iio/admv1355.rst
> new file mode 100644
> index 000000000000..e5dc0cfd9572
> --- /dev/null
> +++ b/Documentation/iio/admv1355.rst

> +Inputs
> +======
> +
> +Only one input feeds the mixer, selected by the ``adi,input-mode`` devicetree
> +property, as it depends on how the board is wired:
> +
> +- ``baseband``: baseband I/Q inputs (BB_IP, BB_IN, BB_QP and BB_QN balls),
> +  which bypass the IF signal chain, so the ``if_complex`` channel and its
> +  children are not present.
> +- ``if-complex``: complex IF I/Q inputs.
> +- ``if-hybrid``: IF hybrid input (IF_HYB ball), whose 90 degree hybrid feeds
> +  the I/Q paths of the IF signal chain.
> +
> +The complex IF input has a low path (1 GHz to 4 GHz) and a high path (3 GHz to
> +12 GHz), selected by the ``band`` attribute of ``if_complex`` (``low`` or
> +``high``). With the IF hybrid input, ``band`` returns ``-EOPNOTSUPP``.
> +
> +The ``hardwaregain`` of ``if_i`` and ``if_q`` sets the IF fine-adjust
> +attenuators, from 0 dB to -1.5 dB in 0.1 dB steps, to correct the I/Q
> +amplitude imbalance, with both the complex IF and the IF hybrid inputs.

If it is an imbalance correction is calibscale more appropriate?
Would line up with calibbias and calibscale below.

> +
> +When the baseband inputs are driven with a common-mode voltage of 0.5 V or
> +less, the mixer gate bias must be set manually. The voltage is given by the
> +``adi,baseband-vicm-microvolt`` devicetree property, only used with the
> +baseband input.
> +
> +
> +LO and mixer
> +============
> +
> +The LO input frequency is given by the ``frequency`` attribute of the ``lo``
> +channel, and the LO tunable filters are set from it:
> +
> +- with an LO input clock in the devicetree, the attribute reports the clock
> +  rate, and the filters are updated on clock rate changes. Writing the
> +  attribute returns ``-EBUSY``. The LO input clock is only supported on 64-bit
> +  platforms, as the LO rates do not fit the 32-bit clock rates.
> +- otherwise, the LO frequency is written to the attribute, from 8.85 GHz to
> +  27.5 GHz, which also updates the filters. Until it is written, reading it
> +  returns ``-ENODATA``, the filters keep their reset defaults, and the
> +  automatic LO nulling is not available.

Your dt docs imply there is a path by which an fpga can configure the filters
directly via ADD_F inputs.  In that case is this writable?  I see some stuff
on the lookup table selection below.  Perhaps refer forwards to that.

> +
> +.. flat-table::
> +   :header-rows: 1
> +
> +   * - Attribute
> +     - Description
> +
> +   * - ``in_altvoltage0_frequency``
> +     - LO input frequency in Hz, only writable without an LO input clock.
> +
> +   * - ``in_altvoltage0_sideband``
> +     - Mixer sideband: ``lower`` when the RF output is below twice the LO
> +       frequency, ``upper`` when above.
> +
> +   * - ``in_altvoltage0_filter_type``
> +     - LO tunable filter settings: ``narrowband`` (default), tuned for each LO
> +       frequency range to minimize spurious mixer products, or ``wideband``,
> +       for an LO frequency that changes continuously, at the expense of
> +       spurious products.

Can we do better than narrowband and wideband?  Normally this is about filter
design not width.  That is via the 3db points.

> +
> +   * - ``in_altvoltage0_calibbias_calibration``
> +     - Write 1 to run the automatic LO nulling, which minimizes the LO leakage
> +       at the RF output. Only with the complex IF or IF hybrid input
> +       (``-EOPNOTSUPP`` otherwise), and for an LO from 12.5 GHz (``-EINVAL``
> +       otherwise). A temperature read also runs the LO nulling loop, which
> +       loses the automatic offsets, so the driver runs the automatic LO
> +       nulling again after it, unless the manual offsets or the filter LUT
> +       are in use, or the automatic LO nulling is no longer supported.
> +
> +   * - ``in_altvoltage0_i_calibphase``, ``in_altvoltage0_q_calibphase``
> +     - LO I/Q phase adjustment, from 0 to 31 with a typical step of 0.6
> +       degrees, to correct the quadrature phase imbalance.
> +
> +   * - ``in_altvoltage0_i_calibbias``, ``in_altvoltage0_q_calibbias``
> +     - Manual LO nulling offsets, from -128 to 127. Writing either offset
> +       switches both paths from the automatic LO nulling to the manual offsets.
> +
> +The sideband rejection is optimized with the LO phase adjustments and the IF
> +fine-adjust attenuators, while measuring the image at the RF output.
> +
> +
> +RF output
> +=========
> +
> +.. flat-table::
> +   :header-rows: 1
> +
> +   * - Attribute
> +     - Description
> +
> +   * - ``out_altvoltage0_band``
> +     - RF output chain: ``low`` (17.7 GHz to 34 GHz) or ``high`` (30 GHz to
> +       55 GHz). The mixer band follows the selection.

Is this something we expect to change at runtime or a feature of the surrounding
circuitry / application.

> +
> +   * - ``out_altvoltage0_hardwaregain``
> +     - Gain of the RF attenuators DSA1 and DSA2 combined, from 0 dB to -30 dB
> +       in 1 dB steps. Following the datasheet RF gain policy, the attenuation
> +       is applied with DSA1 first, from 0 dB to 15 dB, then DSA2, to optimize
> +       the output P1dB and IP3. For the best mixer performance, keep the gain
> +       at 0 dB.
> +
> +   * - ``out_altvoltage0_filter_low_pass_raw``
> +     - RF low-pass filter setting, from 0 to 15, in both RF bands. The higher
> +       the setting, the lower the cutoff frequency. Defaults to 0, the
> +       highest cutoff.
> +
> +   * - ``out_altvoltage0_filter_high_pass_raw``
> +     - RF high-pass filter setting, from 0 to 63, in the high band only. The
> +       higher the setting, the lower the cutoff frequency. Defaults to 63,
> +       the lowest cutoff.
> +
> +The datasheet does not characterize the cutoff frequency of each filter
> +setting, so the settings are unscaled.
> +
> +
> +Lookup tables
> +=============
> +
> +The device has two LUTs to switch its settings without SPI accesses:
> +
> +- the filter LUT, with two pages of 32 entries. Each entry sets the LO
> +  filters, RF band, mixer band and sideband, LO phase and nulling offsets,
> +  IF fine-adjust attenuators, RF filters and GPO_F0 to GPO_F5 outputs.
> +- the gain LUT, with 67 entries, each setting the DSA1 and DSA2 states and the
> +  GPO_G0 to GPO_G4 outputs.
> +
> +The LUT entry is selected by a pointer, from one of these sources, given by the
> +LUT configuration, see `Loading the LUTs`_:
> +
> +- the ADD_F0 to ADD_F4 (filter) or ADD_G0 to ADD_G5 (gain) balls.
> +- an SPI pointer, set through the preset attributes.
> +- a state machine, stepped by the ADD_F4 (filter) or ADD_G5 (gain) ball rising
> +  edges, and reset by the ADD_F3 (filter) or ADD_G4 (gain) ball.

What controls which of these is in use?

> +
> +Optionally, the LUT outputs are applied on the LOAD ball rising edges only.
> +
> +Each LUT entry is a preset, applied through the preset attributes:
> +
> +.. flat-table::
> +   :header-rows: 1
> +
> +   * - Attribute
> +     - Description
> +
> +   * - ``filter_preset``
> +     - Filter LUT entry, from 0 to 63, where the entries 32 to 63 are those of
> +       page 1. It is a device attribute, as the filter LUT controls settings of
> +       all the channels.

Hmm. Alternative to this is a bunch of _en attributes and when any one is enabled
they others are disabled. That does give a cleaner option for what you are covering
with -1 here. I will think a bit more about this.

This smells a bit like the _symbol stuff so maybe the single filter setting makes
sense.  Mapping it to symbol feels like a stretch too far.

> +
> +   * - ``out_altvoltage0_hardwaregain_preset``
> +     - Gain LUT entry, from 0 to 66.
> +
> +The ``_available`` attributes give the valid presets, ``[-1 1 63]`` and
> +``[-1 1 66]``, and the presets work as follows:
> +
> +- writing an entry selects it through the SPI pointer, along with the page for
> +  the filter LUT, then enables the LUT, which applies the LUT configuration and
> +  restarts the state machine. With the balls or the state machine as pointer
> +  source, the hardware selects the entry, within the written page for the
> +  filter LUT.
> +- while the LUT is enabled, writing an entry switches to it immediately, or on
> +  the next LOAD rising edge, without restarting the state machine.

How do we know if it is immediate or next load rising edge?

> +- writing -1, or any negative value, disables the LUT.
> +- reading returns the entry being applied, whatever the pointer source, or -1
> +  while the LUT is disabled.
> +- writing an entry before the LUT is loaded returns ``-ENODATA``.

Using then magic -1 isn't a nice ABI. Have a separate _en attribute for whether
it is in use or not.

> +
> +While a LUT is enabled, the settings it controls follow the applied entry:
> +
> +- the gain LUT controls the RF gain.
> +- the filter LUT controls the RF band, RF filters, sideband, LO frequency and
> +  filter type, LO phase and nulling offsets, and IF fine-adjust attenuators.
> +
> +Reading the attributes of those settings returns the values applied by the LUT,
> +read back from the device, except for the LO frequency and filter type, which
> +return ``-EBUSY``, as the LUT entries hold raw LO filter settings. Writing them
> +returns ``-EBUSY``, as does running the automatic LO nulling while the filter
> +LUT is enabled. Disabling the LUT takes the settings back to their last written
> +values.
> +
> +The RF filters are the exception, as they have a bypass after the LUT: writing
> +``out_altvoltage0_filter_low_pass_raw`` or
> +``out_altvoltage0_filter_high_pass_raw`` while the filter LUT is enabled
> +overrides the LUT setting of that filter, and reading it returns the written
> +value. Writing ``filter_preset`` again takes both filters back to the LUT.

So if we had an _en attribute for the LUT then it would disable if those were written
and we'd have to to reenable it.  Feels like that is both a cleaner interface
and more inline with existing ones.

> +
> +Loading the LUTs
> +----------------
> +
> +The LUTs are loaded through the firmware upload framework, named
> +``iio:deviceX:filter_lut`` and ``iio:deviceX:hardwaregain_lut``. Each blob has
> +a 20-byte header, with the LUT configuration, followed by all the LUT entries,
> +so the blobs have a fixed size: 852 bytes for the filter LUT, with the 32
> +entries of page 0 followed by the 32 entries of page 1, and 154 bytes for the
> +gain LUT. The multi-byte header fields are big-endian. Both filter LUT pages
> +share the LUT configuration.
> +
> +An upload writes the LUT entries and stores the LUT configuration, applied when
> +the LUT gets enabled through its preset. Uploading is rejected while the LUT is
> +enabled, with the ``device-busy`` upload error. If writing the LUT entries
> +fails, the LUT is left unloaded.
> +
> +The ``crc`` field is the CRC-32 (IEEE 802.3, bit-reflected) of the data
> +following it, with a zero seed and no final inversion. In Python, it is
> +``zlib.crc32(data, 0xffffffff) ^ 0xffffffff``.
> +
> +.. flat-table:: Filter LUT header (20 bytes)
> +   :header-rows: 1
> +
> +   * - Offset
> +     - Size
> +     - Field
> +     - Description
> +
> +   * - 0
> +     - 4
> +     - ``magic``
> +     - ``0xAD1355F0``
> +
> +   * - 4
> +     - 4
> +     - ``crc``
> +     - CRC-32 of the data from offset 8
> +
> +   * - 8
> +     - 2
> +     - ``version``
> +     - ``0x0001``
> +
> +   * - 10
> +     - 1
> +     - ``mode``
> +     - Pointer source: 0 for the balls, 1 for the SPI pointer, 2 for the
> +       state machine

Ah. Here is how we know which control method is in use.

Jonathan


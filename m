Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795997643;
	b=yDtOdxg+DJWLcO7fHFGEXEnv+hG/1RmK0YT5POfKpdXyu/gxy7f1gPUFUAH/QNpZHVSq
	 JNcH5Ntsbo8G79nZoB6QH0ObbgZyy9D1h6iHsGCnAHFjWL+v5Xl8pRPz09nq8Rh9LD1vH
	 suxpVJvysJmm2WDpXdnNBRIwOi9jkJb0SZEvIkEh3RpuDZDjEFbnpWsnONNmcRgCIZB1X
	 tWE6SFK4IJdNk9hT/Rt8X/rTPwZjJPYp8r+aPKpuPCgoyBlxjTQ0EcM59TAzcGn6JtBkg
	 maoI3Bx68MaQ96oVBtsQJ+jJcFzoRjNT692SjsyBLMwIaM+RTHRRef1VTpJVJGodO1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997643;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=JIZexoPp/rJcWLMZ5osiac5913T+D61Hq/7xrtICMvc=;
	b=LGrWvJB2ShMNIAklxe1IQIUvqCw6zorIwVv/MEcZwka5Uwrezj5MxKUuR8sdv7jxfqEf
	 y7dJsoFMJeJN12c13CypGD1zsIdn6CwmQCyVEQ0kH7bF21JiizBge/Xrznp6ldMxv+R3N
	 aGFLMJe+XJ7vUoyRrjbK5Chu7u+kQ/nLP0/YjWGYwMJ2vJAWGKp9Ue1BaoJ5wkS6ws/jF
	 kYkBzzDJDj86ra93IDDLuNsJ93oJJXIeKg6qoLf/ojkplnxmzo8xLFjZ+TzzwALbIIM0E
	 fjRnG7CIaMiqi8jZUI2Z0jtenwCupE0fAYHsA5JuosOhoFAZkiNTBQjkBXWLRaOxKNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ur3mU3MB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17E77606A31C
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 00:14:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ur3mU3MB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37F4B1F0089F;
	Mon, 30 Nov 2026 00:14:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997642;
	bh=JIZexoPp/rJcWLMZ5osiac5913T+D61Hq/7xrtICMvc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Ur3mU3MBvbGf5Aa4ol0h9EJtTmXsoybBhN9xrQyybKU7N2eOHkNrlZRVeCSk3E0IP
	 zK89BDeIbPRsr6KZpRa828iizqSKQR2ayU2UwV6H7fXJsdGo2HIbSlorSsKiM7bn43
	 BwX385ZelnOlq5h5PxW6KOxPsPHW04rA4M6+QshLH5dX+vnXlmMuEe2v0H4Uk4TzvH
	 cwZbzx/bofJNXGuERkY3rmZox2FwB9m+xjVENJDpsVyOFaWU8IOhJ9JRCWuLI/7v9k
	 fK/OcPym72f65BswIlWhLgWsNARNcZKMc/pNzjpqdTz/2DFlpOI9Z4b2pkQjex3WNQ
	 eZu3shcKxEJAA==
From: Jonathan Cameron <jic23@kernel.org>
Date: Mon, 30 Nov 2026 00:13:34 +0000
Subject: [PATCH 09/15] iio: humidity: hts221: use
 iio_trigger_set_default_immutable()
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-messing-immutable3323-v1-9-f44aa3082603@oss.qualcomm.com>
References: <20261130-messing-immutable3323-v1-0-f44aa3082603@oss.qualcomm.com>
In-Reply-To: <20261130-messing-immutable3323-v1-0-f44aa3082603@oss.qualcomm.com>
To: linux-iio@vger.kernel.org, linux@analog.com, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Radu Sabau <radu.sabau@analog.com>, Song Qiang <songqiang1304521@gmail.com>, 
 Siratul Islam <siratul.islam@linux.dev>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, 
 Alisa-Dariana Roman <alisa.roman@analog.com>, 
 Ramona Bolboaca <ramona.bolboaca@analog.com>, 
 Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2828;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=JO8CXErr3XNuPcpdqfuzqVod1s6gwhvrOqgfuhkV3pw=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDL+wp6Nm8T8pIJ7p5CtHH6LRBkSLkAiBQe3dQ
 Z1AWahgcjyJAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawy/sBEcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiH2pD/4ww2BcxSEYuEcYN837+KLCh752tIvealDjWmtGa1n07ub
 tf+ceAmod7/30lDcfRqFPhaqo+4OP+Qfg+hKcEqN2UDcfsoGXtT8OpJEoWigrUzQF+WQA/L/Uy4
 C9bG2HLa55CvOcwBpnMxbifOcdb+bIxEhc6eOUnqMrD5o50CXqAjO5ARp0lWQ2m1sPT6r+k7p82
 LyfksjLDXdhg0LQN1g9uKY9ZbF1QYr3UP/7qqRrsylojxhIuubSLeQEpPaNZrEqmuiKdmlqDobR
 KDKg3o+DcLD0IsblrLysUVu1GqcLqIom6nW+2dpUwhYGXr1NAGFyaf8M7xitjZX1fUj3hypyv3d
 EpP5+hiZ1ibp2MRAb34Vutt4viOtZFBEsG43xAldA/ub/T9KO5hjShAB84awJiOyfDCWNUIS1+5
 rXqJ6juHjv8nQUbNYXPLH6eHZyNK30jkNxCoOw+s/0qwlyPP23PcAV/nebw3/KeR0sxhcFPPKXi
 2umWp3qhPvrpYRC58sucIWs232K3xyLtDCeRHvmf7SKO7+hqEXXU6SOFELhf5zspvxVScJJUQiU
 TcyEm/5qZzPzxBSCd98E6GQgNO5QbotZC9i29MRLTRteBgEARIQenH+Wko+BEsXwY6RY/FwFVyn
 /jldRS6i0yyjXeSetwAgOBOe1dm+nZzGUQmVvZQ==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Use iio_trigger_set_default_immutable() rather than taking a reference
to the trigger in probe(). The IIO core now takes the reference during
iio_device_register(), so it is not leaked if probe() fails after the
trigger is set up.

Previously the reference was taken even if devm_iio_trigger_register()
failed, hitting the WARN_ONCE() in iio_trigger_get() for an unregistered
trigger. Return the error before setting the default trigger instead.

The driver only accepts its own data ready trigger and used
hts221_validate_trigger() to enforce that. That callback is equivalent
to iio_validate_own_trigger(). An immutable trigger gives the same
guarantee.

Potential userspace ABI impact. Previously the trigger could be cleared
by writing an empty string, or any name that is not a registered trigger,
to current_trigger. That now fails with -EPERM, as does selecting a
different trigger, which previously failed with -EINVAL. Writing the name
of the current trigger still succeeds. Userspace software may exist that
is dependent on the tear down behavior however that userspace would not
have worked with the existing immutable triggers so needs fixing anyway.

Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 drivers/iio/humidity/hts221_buffer.c | 6 +++---
 drivers/iio/humidity/hts221_core.c   | 9 ---------
 2 files changed, 3 insertions(+), 12 deletions(-)

diff --git a/drivers/iio/humidity/hts221_buffer.c b/drivers/iio/humidity/hts221_buffer.c
index ee81d5e73ab5..5e6f9c9eb08d 100644
--- a/drivers/iio/humidity/hts221_buffer.c
+++ b/drivers/iio/humidity/hts221_buffer.c
@@ -134,10 +134,10 @@ int hts221_allocate_trigger(struct iio_dev *iio_dev)
 	hw->trig->ops = &hts221_trigger_ops;
 
 	err = devm_iio_trigger_register(hw->dev, hw->trig);
+	if (err)
+		return err;
 
-	iio_dev->trig = iio_trigger_get(hw->trig);
-
-	return err;
+	return iio_trigger_set_default_immutable(iio_dev, hw->trig);
 }
 
 static int hts221_buffer_preenable(struct iio_dev *iio_dev)
diff --git a/drivers/iio/humidity/hts221_core.c b/drivers/iio/humidity/hts221_core.c
index 47a10884d812..2b5e71aa7b2e 100644
--- a/drivers/iio/humidity/hts221_core.c
+++ b/drivers/iio/humidity/hts221_core.c
@@ -522,19 +522,10 @@ static int hts221_write_raw(struct iio_dev *iio_dev,
 	return ret;
 }
 
-static int hts221_validate_trigger(struct iio_dev *iio_dev,
-				   struct iio_trigger *trig)
-{
-	struct hts221_hw *hw = iio_priv(iio_dev);
-
-	return hw->trig == trig ? 0 : -EINVAL;
-}
-
 static const struct iio_info hts221_info = {
 	.read_raw = hts221_read_raw,
 	.write_raw = hts221_write_raw,
 	.read_avail = hts221_read_avail,
-	.validate_trigger = hts221_validate_trigger,
 };
 
 static const unsigned long hts221_scan_masks[] = {0x3, 0x0};

-- 
2.56.1


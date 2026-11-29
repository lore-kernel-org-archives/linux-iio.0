Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795986412;
	b=ml2+xeTTKsrGpe4JHEz5akmz3V7HiGa0oY+LGtOMl14bWfCz+YTuhc5/NJhdiRMnpY3P
	 n6+OtxrndySBHc8DQ3O9hP1ru0HysCumEENJReoeN7JWP/Bh2wrdHEnJ1iCSF/DDNLkaK
	 0m4I3D5YqAgy1noOl8zgHsxHXX+t8TYeWbB4lfmD/vgzi72pxB9EasiQkAFVwcLjA+3fq
	 fcp9ozVBJSTmly/dIWWSpJKjH2hkJwwwHoon6A/ZFICy7JgpAv+Jj5tD4kDRLGhalIr39
	 UstVGe7ajCQBEIHQnKYZdfi9hVCut7QVIxEgj5IjfAa9r8JJm40yznwQQ/bm2YN2bZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795986412;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6ezQKrv+d72GT9oGTJNIIv6d36oJWZFqoh72q3O/WGQ=;
	b=PQ8w80W7t2v3ncNMoANWh3ZV7xhE9ZLy385YI0TlWvTfuU0Sve+K/NPbHtQZrhnay6/k
	 XG5RbCm1pYOmNOmi921VdkSmGw+hV+yj5V0m/wgTOcs0gAmW0HboVFgH3bsdUtg3+0lNl
	 0FiWMAf8g2Trz62zmnZOP1d4VX/HGP/QXAXnkkPve1t+D4+3bOC6DhaFpIgwOgeqBKAlV
	 MoSXybcnt3qmdnVQWAOZe1ZKQji6tXOSEL+kCdJnHs93rT4GnG+stsMCJ32xIReVG5vjd
	 7DYW+ixGDIpHKmsCmYPwWCLAkvhmEmlhmrK8DImjhsm25ZZQ0ZsDX8Mq8MZ+ubWiDUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O8xzvM8z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5784E606A31C;
	Sun, 29 Nov 2026 21:06:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O8xzvM8z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 522AA1F00899;
	Sun, 29 Nov 2026 21:06:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795986412;
	bh=6ezQKrv+d72GT9oGTJNIIv6d36oJWZFqoh72q3O/WGQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=O8xzvM8zP0yrPvBUPc8IBfCfFxXxRCNzmOwJUbmvrqIk5htmWlFPMY/mKcNK+K41Q
	 3AqOK+2/RpcpOc+ebg3C7QmrRqruaphq5MXId15C3YvUYZ9iCRdL3nvoiFrbrNcBwo
	 STgr40T+VGO+xu+8snBNblGn3UN7nImpE85Uzmy+HMdEBcEkkA3yWuW5pHPXfo+qPj
	 aklzjTL4buL2/at4B7Fw1S8nN1RR9TLEZZxPPh3VFM//JhEzYOoW4NQ0QzinvGK+jz
	 E9pRiG5ULl5Ft9p7LiYFSEC7e+voH7vP9ukOdwjt0iHls3Pjd5fK17OBUGd5a9f27c
	 1OMpocAePCWBg==
From: Jonathan Cameron <jic23@kernel.org>
Date: Sun, 29 Nov 2026 21:06:13 +0000
Subject: [PATCH 02/25] iio: potentiostat: lmp91000: fix NULL deref setting
 immutable trigger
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
Message-Id: <20261129-messing-fixes3323-v1-2-f01aa73aa628@oss.qualcomm.com>
References: <20261129-messing-fixes3323-v1-0-f01aa73aa628@oss.qualcomm.com>
In-Reply-To: <20261129-messing-fixes3323-v1-0-f01aa73aa628@oss.qualcomm.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Tomislav Denis <tomislav.denis@avl.com>, 
 Matt Ranostay <mranostay@gmail.com>, 
 Abhash Jha <abhashkumarjha123@gmail.com>, 
 Petre Rodan <petre.rodan@subdimension.ro>, 
 =?utf-8?q?M=C3=A5rten_Lindahl?= <martenli@axis.com>, 
 Dan Murphy <dmurphy@ti.com>, Sean Nyekjaer <sean@geanix.com>, 
 Tomas Melin <tomas.melin@vaisala.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Lars-Peter Clausen <lars@metafoo.de>, Leonard Crestez <cdleonard@gmail.com>, 
 Peter Meerwald-Stadler <pmeerw@pmeerw.net>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dixit Parmar <dixitparmar19@gmail.com>, 
 Matti Vaittinen <mazziesaccount@gmail.com>, 
 Stepan Ionichev <sozdayvek@gmail.com>, 
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, 
 Joachim Eastwood <manabian@gmail.com>, 
 Tiberiu Breana <tiberiu.a.breana@intel.com>, 
 Maxwell Doose <maxwell@maxwelld.cc>, Tomasz Duszynski <tduszyns@gmail.com>, 
 Alison Schofield <amsfield22@gmail.com>, Christian Eggers <ceggers@arri.de>, 
 Andreas Klinger <ak@it-klinger.de>, linux-iio@vger.kernel.org, 
 linux@analog.com
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2155;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=D9Kke35mRGoucpnTfDOGmqF4Z80e31sw//clzTbckAc=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDJPZBnYUKwfugjSvrzhVD0hzMS6XSsqKnXhZK
 qQmj9RtMzyJAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawyT2REcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiOZzD/9eFWfrWp+W+V93AAvZ6M866/lPVSJHQ9ZPw6lCWGxfiUJ
 ewLZYLLVRgXzV5f24LNw0Uj+lEgrIyOxydxeahqz2QaHIgjaZEp3dfTqSxRSO9grkydWaW8OXSk
 gIDhzTtrHOWAlF/d17OKm1ni6pMD331aKQkTKME7qzH4h8gHMR6dgTwKIWM4j62k9GJchFXr1OJ
 SxnyvBALE62qBEscGw8tbqaKs2k66vkQbtKUeFKpkqDhzOHjwqES9ucAPQVPJMYamJukwtaP5X9
 iNDxtGcL7PzX2wQ8TbDWmZcdi6hL4Y24HC5OZwQ3EiDkg2jpWjV3TaO+Cv57m2NaIadbc0oDICs
 CgRmYfUeCFd5NGP3riqZIGStQYqoj+qkw821dHXsH6mqEVgnyp6a7dQmaMdRFcUfXin7bocqyy0
 Qqe4ld0QPghimQ4LHOxnID6a7JrYQmheFLTTGXYzBNskV959JnqXdZJZ3f3fT9TIuJ3o2ZOvcqw
 SLLClzwj1EnIqFBo6IimLdPY/lU6/ZreF+FBwTiDBjMAN/CJ3/fAC9OS3PTjR1Dh0f4crdBj011
 omN4quijAzKD246Cy1UNASrptaYGBxUFyph0yKvbmmB9cIWQWFTcHKGTX1n3WSMOAFqsGWxMHcT
 idGgLIjn4Pbt5WRNBEwHcj9bbF8j2kr1pwh/VRw==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

lmp91000_probe() calls iio_channel_cb_get_iio_dev(data->cb_buffer) to
find the ADC device on which to set the immutable trigger, but
data->cb_buffer is only assigned later by iio_channel_get_all_cb(). At
that point it is still NULL, so iio_channel_cb_get_iio_dev() dereferences
a NULL pointer.

The call also took place before the trigger was registered, which
triggers the WARN_ONCE() in iio_trigger_get() for an unregistered
trigger.

Move the call to after the callback buffer has been obtained, when the
trigger is also registered, and unwind the callback buffer on failure.

Fixes: 67e17300dc1d ("iio: potentiostat: add LMP91000 support")
Cc: stable@vger.kernel.org
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

---

LLM found this one whilst I was working on a broader cleanup.
Note despite this being a nasty bug I'll most likely take it for
the next merge window as I have a large series coming on top
of this.
---
 drivers/iio/potentiostat/lmp91000.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/iio/potentiostat/lmp91000.c b/drivers/iio/potentiostat/lmp91000.c
index 53f181cbc0b8..676e5e962a93 100644
--- a/drivers/iio/potentiostat/lmp91000.c
+++ b/drivers/iio/potentiostat/lmp91000.c
@@ -330,13 +330,6 @@ static int lmp91000_probe(struct i2c_client *client)
 	if (ret)
 		return ret;
 
-	ret = iio_trigger_set_immutable(iio_channel_cb_get_iio_dev(data->cb_buffer),
-					data->trig);
-	if (ret) {
-		dev_err(dev, "cannot set immutable trigger.\n");
-		return ret;
-	}
-
 	ret = iio_trigger_register(data->trig);
 	if (ret) {
 		dev_err(dev, "cannot register iio trigger.\n");
@@ -363,6 +356,13 @@ static int lmp91000_probe(struct i2c_client *client)
 
 	data->adc_chan = iio_channel_cb_get_channels(data->cb_buffer);
 
+	ret = iio_trigger_set_immutable(iio_channel_cb_get_iio_dev(data->cb_buffer),
+					data->trig);
+	if (ret) {
+		dev_err(dev, "cannot set immutable trigger.\n");
+		goto error_unreg_cb_buffer;
+	}
+
 	ret = iio_device_register(indio_dev);
 	if (ret)
 		goto error_unreg_cb_buffer;

-- 
2.56.1


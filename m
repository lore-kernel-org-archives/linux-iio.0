Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795997623;
	b=r+2NDg8Nmb3XG9sRzqHAt66lGAH9QzjbuRZYKVz4xVvaR25oJfQhv0ej9XmgWqvybNMF
	 QE2X/HFa+vRv1dvIJQuTvICRvD58nCa0szg7zhKlTKQND5pEAn1vF9LFol63Z4Rh9Uc0j
	 zbmDv9D92aunTZognIoYn+DzuPWTRoEpYQw+rXThRVDsw6TBm5yQQNevpsrpa31fbAo7P
	 0UIzvqWOtm8UOYB3u9RKr64QnxnIhO2DH0geDKzrwH7AKzo+5mxYdVUrfTpouBaikTqZ0
	 SGscIcTxIdhFixH+xcoY4ndkV9J845IM+ZXI1oTv2N/bj7y6pqQ1j9TFKHMG9882sMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997623;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mwlz5tecWv14Yo5WdqTurQWvqEV85NJ9hnGjOxCZX7g=;
	b=oT+7ax0MI3pmjYqiNUscVwH93kc0QrlAQzZc/E0OZGbhJzEJf6oYicdh8zlCiqgGF8TJ
	 uGUYaK8aReSLH0FyqmTJeHyUuuvt3o2VmdtxbVhaMSSOsrZvyV/iim+lva3rWOf0W9qIo
	 JQy2x6jjUYJBH2Smz07ehLvWv+leb42j9TGGUVEWHxMBiqqqpyl6C5eXw/pZ6J/dRMAS8
	 ljIoD5kbhTRncy5pFwMEEFXa1YVo6UA7b1EHz9ziidy5p8SzLUkcnVjTlKEZgQV0dl8PF
	 Lh6tJBOjnW1u370WiIZ04tOzWdChm9sg0mFRzrNzWrLUvGT9VTk1u4j+xoFxV8VJZxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ncceCbDV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 981D6606A31C
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 00:13:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ncceCbDV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F92D1F00897;
	Mon, 30 Nov 2026 00:13:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997623;
	bh=mwlz5tecWv14Yo5WdqTurQWvqEV85NJ9hnGjOxCZX7g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ncceCbDVccTzP7O3mtq9K5vZHrrOaBLQNUi5PQmhQjFezh4mj3j8l/R5JJ++iMf4b
	 uepE5/hkVSJ1yocdFuzkNergJVn/d5UjxVqj6SfhLojMrQZVZT8x9u7pK/xIPXvPCH
	 6BRuvThRU/61jVjvr39zu2zJQI1NagQFlh64tMLMp6t4yvSL8ydh5vNL7qjDj7ICCk
	 qEZ6W6iaJjZB4aY+LgtuGuH//m0QWsruL9yQDxurnr5LxjEqne1UzFTtubEvTVoYzK
	 UhDHRP8T+VdQYAGUk00GxhkrwPYrvoY1eP4IuLcRP8Zh4B1ZCiX7ZKfAviBi+uO1rB
	 kTA1J0tw4ylMQ==
From: Jonathan Cameron <jic23@kernel.org>
Date: Mon, 30 Nov 2026 00:13:26 +0000
Subject: [PATCH 01/15] iio: core: add iio_trigger_set_default_immutable()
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
Message-Id: <20261130-messing-immutable3323-v1-1-f44aa3082603@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3804;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=j5Y3wHDoTHgQf23MduhUqw7CTxuCiNV64z8Voqb/ZXc=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDL+vYmtxg0zel5SrTZM/BDJlozUUu/F+cRk6Y
 7GNlIl/G9WJAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawy/rxEcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiK15D/4v6r1LZ/57H60kitmioAdwanOZD1uDvmcozy22HwF4pwT
 g50R2R54j9vsCZRuDubREzzwDhUg/8h003I2qdB4U8JtbsU7GNS9GayFDplebeYq6YiJUSf/zhO
 ZFj4JKh6lPFwpjBIgIvtmzj9RaOPrSZ0+LCLlTr7agP7ECmeKeOYMR3lWJ+mwiSb5VOuic86V9H
 st9pgu73V5b92wuveOjYymzcPzIg02YhUR4DDIZU1Y7nsWZRyDcnqVga/UNZ4H4SrbuZxBMdLgB
 74elVtPiC4dYhpjZK74qv6+O4QovQLYisRD2bXhIU8uezwoTonw3cQwOPFFAd1Tr5haSegORf4X
 yMJjYpdjCjYcv8kWznY8awiPQFiAysGgXu1gYMPDdnlr0h7jfMccnBtw4oITiiL19M0L1b+npmA
 9NfOyic9WSb4b9edox46LC5YfWF+ASUMCf9fgLJdI3MxxCLdNZ67dCYSfgogkSXZ1iIWzG1gMge
 HjpcKsfM8E/W3V7A9IP/XrgbstqZN2izzh9xhC1288mB9M4PAQUep4c5W6WWxXk6rV6a66iz7QN
 NRZjxYGI5btKNQVIYhs53o7lSoSr68/WEcjZWbL+1P0BfOw9GVmTbVKdEnqpEL6SOaozCC58A9m
 RM95SXmR2ZW5yxVCSopLGVLgZMI7ix98lhh3cPg==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

iio_trigger_set_immutable() takes a reference to the trigger immediately.
When used by a driver to associate an IIO device with a IIO trigger
registered by the same driver during probe, that has the
same problem addressed by the introduction of default_trigger [#1]:
if probe fails before INDIO_BUFFER_TRIGGERED is set, iio_dev_release()
does not drop the reference and it is leaked.

Add iio_trigger_set_default_immutable() which sets
indio_dev->default_trigger and marks the trigger read only, leaving the
IIO core to take the reference in iio_device_register(). It must be
called before the device is registered.

iio_trigger_set_immutable() remains for setting the trigger on an IIO
device that may already be registered, such as one belonging to another
driver. Document the difference.

Link: https://lore.kernel.org/linux-iio/20261116014823.3132576-2-jic23@kernel.org/ #1
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

---
This whole series is build tested only and whilst it seems to be safe
enough some runtime testing on real devices would be much appreciated.
LLM used to prepare this.
---
 drivers/iio/industrialio-trigger.c | 22 ++++++++++++++++++++++
 include/linux/iio/trigger.h        | 17 +++++++++++++++++
 2 files changed, 39 insertions(+)

diff --git a/drivers/iio/industrialio-trigger.c b/drivers/iio/industrialio-trigger.c
index ba8fe61b3a37..5cff1bbeae2f 100644
--- a/drivers/iio/industrialio-trigger.c
+++ b/drivers/iio/industrialio-trigger.c
@@ -128,6 +128,28 @@ int iio_trigger_set_immutable(struct iio_dev *indio_dev, struct iio_trigger *tri
 }
 EXPORT_SYMBOL(iio_trigger_set_immutable);
 
+int iio_trigger_set_default_immutable(struct iio_dev *indio_dev,
+				      struct iio_trigger *trig)
+{
+	struct iio_dev_opaque *iio_dev_opaque;
+
+	if (!indio_dev || !trig)
+		return -EINVAL;
+
+	/* The reference is taken in iio_device_register() */
+	if (WARN_ON(device_is_registered(&indio_dev->dev)))
+		return -EBUSY;
+
+	iio_dev_opaque = to_iio_dev_opaque(indio_dev);
+	WARN_ON(iio_dev_opaque->trig_readonly);
+
+	indio_dev->default_trigger = trig;
+	iio_dev_opaque->trig_readonly = true;
+
+	return 0;
+}
+EXPORT_SYMBOL(iio_trigger_set_default_immutable);
+
 /* Search for trigger by name, assuming iio_trigger_list_lock held */
 static struct iio_trigger *__iio_trigger_find_by_name(const char *name)
 {
diff --git a/include/linux/iio/trigger.h b/include/linux/iio/trigger.h
index bce3b1788199..56731365a8f9 100644
--- a/include/linux/iio/trigger.h
+++ b/include/linux/iio/trigger.h
@@ -148,9 +148,26 @@ void iio_trigger_unregister(struct iio_trigger *trig_info);
  * @indio_dev: IIO device structure containing the device
  * @trig: trigger to assign to device
  *
+ * A reference to @trig is taken immediately. This is intended for setting
+ * the trigger of an IIO device that may already be registered, such as one
+ * provided by another driver. For a driver's own IIO device prior to
+ * registration use iio_trigger_set_default_immutable() instead.
  **/
 int iio_trigger_set_immutable(struct iio_dev *indio_dev, struct iio_trigger *trig);
 
+/**
+ * iio_trigger_set_default_immutable() - set an immutable default trigger
+ *
+ * @indio_dev: IIO device structure containing the device
+ * @trig: trigger to assign to device
+ *
+ * As for setting &iio_dev.default_trigger, no reference to @trig is taken
+ * by this call. The IIO core takes one in iio_device_register(). Must be
+ * called before iio_device_register().
+ **/
+int iio_trigger_set_default_immutable(struct iio_dev *indio_dev,
+				      struct iio_trigger *trig);
+
 void iio_trigger_poll(struct iio_trigger *trig);
 void iio_trigger_poll_nested(struct iio_trigger *trig);
 

-- 
2.56.1


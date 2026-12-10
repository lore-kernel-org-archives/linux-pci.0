Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926950;
	b=YBszz6W5VU2cBpnDtefbkdrh3YopwR14A+7VskssxuT4dHYBHGyc/J08EKVsTteOOi5P
	 vJb/elbRAcaaaY+FPSrsWu56Pn4xCT9+SP42DkfGWgQljhOxXfH9YjvVfKdxgVlqSZx6p
	 TRXhdPGkA7NdO0i8qr5Vo6antIh81m86M7/w8rZ0RMbtWyAD094hv9/CBpbg7YEtcchTW
	 3MobNBs1ttse5M+1HIvHX/FPeRVfcmljDffMzMMZIpSV43/VUMqGpXSnp7M+X5KQhTFR6
	 GpiHT7aCz5ditRIl5rVezBzApBAPwmYLdeJTEMFccAnLwJXc2wfWYn1EKFExzZ9HNWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926950;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JN9PHnExKEc34GHlXcniMqulnQdOkZd5gx32ZFLYZkw=;
	b=KvY2s96z60TOhvf6AOmxXpBdi39hxQsJPpoVzZh3BufVEgl4C6x8OeU02U+LSf4JLDDm
	 Oaux7nxPNdVY0ixT1evGo+InR2CxWu/DK0w1owAeKrb0VXllBa74RcDxuh10+KKTWfft1
	 ccGPUVUinRALq28DumXqsGwUzSI7XyoctJT9H4WTIFYNZc8dNLDz6GKRDNMUyToWAbzI2
	 8zGJ0Hej0o8zQVWCmNl6XrrQc/s7tigE2RpIjgg7Tl8KC92M+df+/HBMQtVjLP58EA1HT
	 JPB3xlMOM6BfLB/Cc6Yunuc+F9psRAdNw4dTeQn89WdPOIdaRFIMQu8ey8JrOrq/s7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFOEXDgd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2DD1606A33A
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 18:22:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFOEXDgd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 573EE1F0092B;
	Thu, 10 Dec 2026 18:22:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926949;
	bh=JN9PHnExKEc34GHlXcniMqulnQdOkZd5gx32ZFLYZkw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mFOEXDgd9HPrXvJdxwy7CHubehm3/Xp1N8+mRRPBTUxTbssg2jhzQNg5S7xVO2qWl
	 PnqEWR/FOL8MouDp0nk6w54VYOx1hRT/GPEpsstAu6zNSdJrADsPNCr5QgQvuMc8n/
	 kZrtgzDTrHXDZ+EBf8fxtR29zlED7cpQVDVH1IrFX7Cp/apOlLMMCosC6Kn1y5Sib7
	 oJ+FyhRM9mtJmFYGzmMCcU/qR08g3b/BWuK6IeJyuDPv9LtfbuXW6y5LezipYmf3BA
	 AuK11Nk1QSqmu0V8RYb9PM1I8kK4pRW50TIqgpd6uxwA+q6/mGEqfyXjZpBTF/N191
	 WgdT+2+HWWMlw==
Message-ID: <sashiko-outbox-261836@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9] Introduce Cray ClusterStor E1000 NVMe slot LED
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tony Hutter" <hutter2@llnl.gov>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <ead68bda-130e-4fad-bfec-2c4199024a7b@llnl.gov>
References: <ead68bda-130e-4fad-bfec-2c4199024a7b@llnl.gov>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 18:22:28 +0000

Thank you for your contribution! Sashiko AI review found 19 potential
issues to consider:
- [Critical] PCI: pciehp: craye1k_new_smi() clobbers IPMI SMI device
  driver_data
- [High] PCI: pciehp: craye1k_smi_gone() leaks ipmi_user and causes UAF
- [High] PCI: pciehp: repeated craye1k_init() calls corrupt smi_watchers
  list
- [High] PCI: pciehp: out-of-bounds read in craye1k_do_command() on
  empty responses
- [High] PCI: pciehp: off-by-one retry check in craye1k_set_primary()
  and LED setter
- [High] PCI: pciehp: craye1k_do_message() ignores -ERESTARTSYS and
  truncates rc
- [High] PCI: pciehp: missing reinit_completion() and rx lock in
  craye1k_do_message()
- [Medium] PCI: pciehp: craye1k_new_smi() overwrites and leaks
  craye1k_global
- [Medium] PCI: pciehp: craye1k driver ignores IPMI completion code in
  rx_result
- [Medium] PCI: pciehp: use-after-free in craye1k_set_attention_status()
  after unlock
- [Medium] PCI: pciehp: unprivileged sysfs read mutates BMC primary
  state in craye1k
- [Medium] PCI: pciehp: missing status > 3 validation in
  craye1k_set_attention_status()
- [Medium] pciehp: bad status and extra sleeps in
  craye1k_set_attention_status()
- [Low] pciehp: unconditional memcpy() with NULL dst in
  __craye1k_do_command()
- [Low] pciehp: unused and uninitialized struct mutex lock in struct
  craye1k
- [Low] pciehp: redundant return statement left over in pcie_hp_init()
- [Low] pciehp: misplaced MODULE_* tags in built-in pciehp_craye1k.c
- [Low] pciehp: ineffective ipmi_retries and ipmi_timeout_ms in
  pciehp_craye1k.c
- [Low] PCI: pciehp: craye1k MODULE_* macros pollute pciehp modinfo
  metadata
--

commit 9f0862e2317cc13c382838a68ca30d40f54e5f11
Author: Tony Hutter <hutter2@llnl.gov>

Introduce Cray ClusterStor E1000 NVMe slot LED driver

This commit adds built-in pciehp extensions to control the locate and
fault LEDs on the 24 NVMe slots of the Cray ClusterStor E1000 via IPMI,
exposing them through /sys/bus/pci/slots/<slot>/attention.

> diff --git a/drivers/pci/hotplug/pciehp_core.c b/drivers/pci/hotplug/pcie=
hp_core.c
> index a25fbd9954247..4e5d33cea353c 100644
> --- a/drivers/pci/hotplug/pciehp_core.c
> +++ b/drivers/pci/hotplug/pciehp_core.c
> @@ -72,6 +72,22 @@ static int init_slot(struct controller *ctrl)
>  	} else if (ctrl->pcie->port->hotplug_user_indicators) {
>  		ops->get_attention_status =3D pciehp_get_raw_indicator_status;
>  		ops->set_attention_status =3D pciehp_set_raw_indicator_status;
> +	} else if (is_craye1k_slot(ctrl)) {
> +		/*
> +		 * The Cray E1000 driver controls slots 1-24.  Initialize the
> +		 * Cray E1000 driver when slot 1 is seen.
> +		 */
> +		if (PSN(ctrl) =3D=3D 1) {
> +			retval =3D craye1k_init();
> +			if (retval) {
> +				ctrl_err(ctrl,
> +					 "Error loading Cray E1000 extensions");
> +				kfree(ops);
> +				return retval;
> +			}
> +		}
> +		ops->get_attention_status =3D craye1k_get_attention_status;
> +		ops->set_attention_status =3D craye1k_set_attention_status;
>  	}

[Severity: High]
Can repeated init_slot() calls for PSN(ctrl) =3D=3D 1 corrupt the global
smi_watchers list?

craye1k_init() passes the static craye1k_smi_watcher to
ipmi_smi_watcher_register(), which unconditionally calls
list_add(&watcher->link, &smi_watchers), and neither init_slot()'s error
path nor pciehp_remove() ever unregisters it.  Unbinding and rebinding
slot 1 (or retrying after pci_hp_initialize() fails) inserts the same
list entry twice, corrupting smi_watchers and leaking the previous
craye1k_global instance.

Also, if slot 1 is absent or fails probe, craye1k_init() never runs and
slots 2-24 permanently return -EOPNOTSUPP, and is_craye1k_slot() matches
any hotplug port on the board reporting PSN in 1-24.

> @@ -377,8 +393,10 @@ int __init pcie_hp_init(void)
> =20
>  	retval =3D pcie_port_service_register(&hpdriver_portdrv);
>  	pr_debug("pcie_port_service_register =3D %d\n", retval);
> -	if (retval)
> +	if (retval) {
>  		pr_debug("Failure to register service\n");
> +		return retval;
> +	}
> =20
>  	return retval;
>  }

[Severity: Low]
Is this added return retval; leftover dead churn from moving
craye1k_init() out of pcie_hp_init()?  The function already returns retval
on the next line.

> diff --git a/drivers/pci/hotplug/pciehp_craye1k.c b/drivers/pci/hotplug/p=
ciehp_craye1k.c
> new file mode 100644
> index 0000000000000..88ea77d67f86f
> --- /dev/null
> +++ b/drivers/pci/hotplug/pciehp_craye1k.c
> @@ -0,0 +1,687 @@

[ ... ]

> +#include <linux/module.h>

[Severity: Low]
Should linux/module.h and the MODULE_* macros at the bottom of this file
be removed?

pciehp was made explicitly non-modular in 70626d883851 ("PCI: pciehp:
Make explicitly non-modular") and pciehp_craye1k.o is linked into
pciehp-objs.  Keeping them emits pciehp.file into modules.builtin and
pollutes modules.builtin.modinfo (THIS_MODULE is already defined in
linux/init.h).

[ ... ]

> +struct craye1k {
> +	struct device *dev;   /* BMC device */
> +	struct mutex lock;

[Severity: Low]
Is struct mutex lock in struct craye1k dead leftover code?  Locking uses
the file-scope craye1k_lock, and craye1k->lock is never initialized or
referenced.

[ ... ]

> +	/* Set rx_result to the IPMI completion code */
> +	if (msg->msg.data_len > 0)
> +		craye1k->rx_result =3D msg->msg.data[0];
> +	else
> +		craye1k->rx_result =3D IPMI_UNKNOWN_ERR_COMPLETION_CODE;

[Severity: Medium]
Why is craye1k->rx_result stored here but never checked anywhere in the
driver?  When the BMC returns a non-zero completion code or the IPMI
handler synthesizes an error response, craye1k_do_command() ignores
rx_result and treats the failed command as successful.

[ ... ]

> +	dev_set_drvdata(dev, craye1k);
> +
> +	rc =3D ipmi_create_user(craye1k->iface, &craye1k_user_hndl, craye1k,
> +			      &craye1k->user);
> +	if (rc < 0) {
> +		dev_err(dev, "Unable to register IPMI user, iface %d\n",
> +			craye1k->iface);
> +		kfree(craye1k);
> +		dev_set_drvdata(dev, NULL);
> +		return;
> +	}

[Severity: Critical]
Does craye1k_new_smi() clobber the private driver_data owned by the IPMI
SMI driver on dev?

ipmi_smi_watcher_register() passes intf->si_dev as dev, where ipmi_si
(try_smi_init()) stores struct smi_info * and ipmi_ssif (ssif_probe())
stores struct ssif_info *.  pciehp_craye1k never calls dev_get_drvdata(),
yet this overwrites dev->driver_data with craye1k (or NULL on error).

Any unprivileged local user reading world-readable sysfs attributes on
the SMI device (such as type_show() in drivers/char/ipmi/ipmi_si_intf.c)
then dereferences struct craye1k * as struct smi_info *, causing type
confusion, out-of-bounds reads, or a kernel oops.

[ ... ]

> +	mutex_lock(&craye1k_lock);
> +
> +	/* There's only one node controller so driver data should not be set */
> +	WARN_ON(craye1k_global);
> +
> +	craye1k_global =3D craye1k;
> +	craye1k->parent =3D craye1k_debugfs_init(craye1k);
> +	mutex_unlock(&craye1k_lock);

[Severity: Medium]
If a second IPMI SMI interface is registered, does this leak the prior
craye1k_global, its ipmi_user, and its debugfs directory?  Rather than
rejecting a duplicate interface and cleaning up craye1k and
craye1k->user, this warns and unconditionally overwrites craye1k_global,
causing the second debugfs_create_dir() to fail with -EEXIST.

[ ... ]

> +static void craye1k_smi_gone(int iface)
> +{
> +	pr_warn("craye1k: Got unexpected smi_gone, iface=3D%d", iface);
> +
> +	mutex_lock(&craye1k_lock);
> +	if (craye1k_global) {
> +		debugfs_remove_recursive(craye1k_global->parent);
> +		kfree(craye1k_global);
> +		craye1k_global =3D NULL;
> +	}
> +	mutex_unlock(&craye1k_lock);
> +}

[Severity: High]
Can craye1k_smi_gone() cause a use-after-free in craye1k_msg_handler()
and leak craye1k_global->user?

ipmi_unregister_smi() calls smi_gone() before _ipmi_destroy_user(), and
_ipmi_destroy_user() only drops one of the two kref references on
struct ipmi_user.  Because craye1k_smi_gone() never calls
ipmi_destroy_user(craye1k_global->user), the ipmi_user, ipmi_smi, and
SMI module reference are permanently leaked, and a queued message can
still invoke craye1k_msg_handler() after craye1k_global is freed:

CPU0                              CPU1
ipmi_unregister_smi()
  w->smi_gone()
    craye1k_smi_gone()
      kfree(craye1k_global)
                                  smi_work()
                                    craye1k_msg_handler(..., craye1k)
                                      craye1k->tx_msg_id  <-- use-after-free

craye1k_smi_gone() also never checks craye1k_global->iface =3D=3D iface, so
removing an unrelated SMI interface frees craye1k_global while its active
ipmi_user continues receiving callbacks.

[ ... ]

> +	rc =3D ipmi_request_settime(craye1k->user, &craye1k->address,
> +				  craye1k->tx_msg_id, &craye1k->tx_msg, craye1k,
> +				  0, craye1k->ipmi_retries,
> +				  craye1k->ipmi_timeout_ms);

[Severity: Low]
Do ipmi_retries and ipmi_timeout_ms have any effect here?
craye1k->address.addr_type is IPMI_SYSTEM_INTERFACE_ADDR_TYPE, which
i_ipmi_request() dispatches to i_ipmi_req_sysintf() where both parameters
are ignored, making those defaults and their debugfs tunables no-ops.

[ ... ]

> +static int craye1k_do_message(struct craye1k *craye1k)
> +{
> +	int rc;
> +	struct completion *read_complete =3D &craye1k->read_complete;
> +	unsigned long tout =3D msecs_to_jiffies(craye1k->completion_timeout_ms);
> +
> +	WARN_ON(!mutex_is_locked(&craye1k_lock));
> +
> +	rc =3D craye1k_send_message(craye1k);
> +	if (rc)
> +		return rc;
> +
> +	rc =3D wait_for_completion_killable_timeout(read_complete, tout);
> +	if (rc =3D=3D 0) {
> +		/* timed out */
> +		craye1k->completion_timeout++;
> +		return -ETIME;
> +	}
> +
> +	return 0;
> +}

[Severity: High]
Does craye1k_do_message() treat -ERESTARTSYS from
wait_for_completion_killable_timeout() as a successful reply?

When an unprivileged user reading /sys/bus/pci/slots/<1..24>/attention
receives SIGKILL, wait_for_completion_killable_timeout() returns
-ERESTARTSYS, which bypasses if (rc =3D=3D 0) and returns 0 while the IPMI
reply is still in flight, reading stale or concurrently written
rx_msg_data and continuing retry sleeps.  Storing the long return value
in int rc can also truncate large timeouts configured through debugfs.

[Severity: High]
Can a late IPMI reply permanently desynchronize read_complete and race on
rx_msg_data?

read_complete is never reset with reinit_completion() before sending a
new request, and craye1k_msg_handler() runs in smi_work() without any
lock shared with craye1k_send_message() or craye1k_do_command().  Since
completion_timeout_ms defaults to 300ms, a late reply to command N can
leave read_complete signaled for command N+1 or overwrite rx_msg_data
concurrently:

CPU0                              CPU1
craye1k_do_message() (cmd N)
  wait_for_completion...() -> 0
  return -ETIME
                                  smi_work() -> craye1k_msg_handler()
                                    msg->msgid =3D=3D tx_msg_id (N)
                                    write rx_msg_data / rx_msg_len
                                    complete(&read_complete)
craye1k_do_message() (cmd N+1)
  tx_msg_id++
  ipmi_request_settime()
  wait_for_completion...()        <-- consumes stale cmd N completion

Calling reinit_completion() and serializing tx_msg_id, rx_result,
rx_msg_len, and rx_msg_data with a spinlock shared with
craye1k_msg_handler() would prevent both issues.

[ ... ]

> +	rc =3D craye1k_do_message(craye1k);
> +	if (rc =3D=3D 0)
> +		memcpy(recv_data, craye1k->rx_msg_data, recv_data_len);

[Severity: Low]
Does __craye1k_do_command() call memcpy(NULL, ..., 0) on every successful
command?  Its only caller craye1k_do_command() always passes NULL and 0
for recv_data and recv_data_len, which is undefined behavior in C and can
trip sanitizer checks; the unused parameters can be removed or guarded.

[ ... ]

> +	if (craye1k->tx_msg.data_len =3D=3D 0)
> +		return 0;
> +
> +	/* Return last received byte value */
> +	return craye1k->rx_msg_data[craye1k->rx_msg_len - 1];

[Severity: High]
Should this check craye1k->rx_msg_len =3D=3D 0 instead of
craye1k->tx_msg.data_len =3D=3D 0?

Every caller passes a non-zero send_data_len, whereas an IPMI error
response (deliver_err_response() sets data_len =3D 1) or an empty reply
leaves craye1k->rx_msg_len =3D=3D 0 in craye1k_msg_handler().  Indexing
rx_msg_data[rx_msg_len - 1] then underflows to ULONG_MAX and reads out of
bounds before rx_msg_data[], reachable by any unprivileged user reading
/sys/bus/pci/slots/<1..24>/attention.

[ ... ]

> +	while (tries--) {
> +		msleep(500);
> +		if (craye1k_is_primary(craye1k))
> +			break;
> +	}
> +
> +	if (tries =3D=3D 0) {
> +		craye1k->set_primary_failed++;
> +		return -1;	/* never reported that it's primary */
> +	}

[Severity: High]
Is the if (tries =3D=3D 0) check off by one here and in
craye1k_set_attention_status()?

When while (tries--) exhausts all retries, tries is -1, so tries =3D=3D 0 is
false and both craye1k_set_primary() and craye1k_set_attention_status()
return 0 on failure.  Conversely, when the last attempt succeeds and hits
break, tries is 0, so both functions falsely report an error (-1 or
-EIO).

[ ... ]

> +	rc =3D  __craye1k_get_attention_status(hotplug_slot, status, true);

[Severity: Medium]
Should a read-only get_attention_status() call pass set_primary =3D true?

/sys/bus/pci/slots/<1..24>/attention is world-readable (S_IRUGO), so any
unprivileged local user reading it can send CRAYE1K_SUBCMD_SET_PRIMARY,
taking dual-node BMC primary ownership away from the peer server and
holding craye1k_lock across multi-second uninterruptible msleep() delays.

[ ... ]

> +		/* Write value twice to increase success rate */
> +		locate =3D (status & 0x2) >> 1;
> +		craye1k_set_slot_led(craye1k, slot, 1, locate);
> +		if (craye1k_set_slot_led(craye1k, slot, 1, locate) !=3D 0) {
> +			craye1k->set_led_locate_failed++;
> +			continue;	/* fail, retry */
> +		}
> +
> +		msleep(CRAYE1K_POST_CMD_WAIT_MS);
> +
> +		fault =3D status & 0x1;
> +		craye1k_set_slot_led(craye1k, slot, 0, fault);
> +		if (craye1k_set_slot_led(craye1k, slot, 0, fault) !=3D 0) {
> +			craye1k->set_led_fault_failed++;
> +			continue;	/* fail, retry */
> +		}
> +
> +		msleep(CRAYE1K_POST_CMD_WAIT_MS);
> +
> +		rc =3D __craye1k_get_attention_status(hotplug_slot, &new_status,
> +						    false);
> +
> +		msleep(CRAYE1K_POST_CMD_WAIT_MS);
> +
> +		if (rc =3D=3D 0 && new_status =3D=3D status)
> +			break;	/* success */

[Severity: Medium]
Should craye1k_set_attention_status() validate status <=3D 3 before writing
the LEDs and comparing readback?  attention_write_file() passes any u8
from userspace, so any value above 3 updates the LEDs to status & 0x3 and
then fails new_status =3D=3D status on all 4 retries.

[ ... ]

> +		msleep(500 + (get_random_long() % 500));
> +	}

[Severity: Medium]
Can the redundant sleeps in craye1k_set_attention_status() be trimmed
while craye1k_lock is held?

__craye1k_get_attention_status() already sleeps CRAYE1K_POST_CMD_WAIT_MS
before returning, so the msleep(CRAYE1K_POST_CMD_WAIT_MS) right after it
adds an extra 200ms on every write, and this 500-999ms backoff sleep runs
while holding craye1k_lock even after the final retry attempt.  Combined
with unvalidated status >=3D 4 forcing all 4 retries, this stalls other
slot operations and blocks craye1k_smi_gone() under smi_watchers_mutex.

> +	mutex_unlock(&craye1k_lock);
> +	if (tries =3D=3D 0) {
> +		craye1k->set_led_failed++;
> +		return -EIO;
> +	}

[Severity: Medium]
Can craye1k->set_led_failed++ cause a use-after-free once craye1k_lock is
released?

craye1k_lock is the only pin keeping craye1k_global alive, so
craye1k_smi_gone() can free craye1k right after mutex_unlock():

CPU0                              CPU1
craye1k_set_attention_status()
  mutex_unlock(&craye1k_lock)
                                  craye1k_smi_gone()
                                    mutex_lock(&craye1k_lock)
                                    kfree(craye1k_global)
                                    craye1k_global =3D NULL
                                    mutex_unlock(&craye1k_lock)
  craye1k->set_led_failed++       <-- use-after-free

Moving the failure check and counter increment before
mutex_unlock(&craye1k_lock) avoids both the use-after-free and the data
race on set_led_failed.

[ ... ]

> +MODULE_LICENSE("GPL");
> +MODULE_AUTHOR("Tony Hutter <hutter2@llnl.gov>");
> +MODULE_DESCRIPTION("Cray E1000 NVMe Slot LED driver");

[Severity: Low]
Do these MODULE_* macros mislabel the built-in pciehp driver?  Because
pciehp_craye1k.o is linked into pciehp-objs, they emit .modinfo entries
under KBUILD_MODNAME pciehp, causing modules.builtin.modinfo to describe
the entire generic PCIe hotplug driver as the Cray E1000 NVMe Slot LED
driver.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/ead68bda-130e-4fad-=
bfec-2c4199024a7b@llnl.gov?part=3D1

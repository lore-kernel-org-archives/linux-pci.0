Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277110;
	b=eXdPfpFrYBhf0rUReLv2wVdvyQtSkfM9jZULeJscDN9rbGGxTfwIalUx6wmvZApEpz9t
	 c/05JiSlUhS/Sn/FRvThu146iFCSgY4D/EtX3MqAk5rM7zk5D0bQQGx4dDrmuAx5OwChP
	 T7UqqnleeibC/hCjGGe8Lp1lL/RmJwhELu/B4G/FJG1ank4SGLLtoYH3FJ8hYwh59qnAN
	 yVW0g1CISKLqTweBhVbHAHsfxeU0UyveASdq9ORnbH/KpfQTc8CCGNX9l7LknnU8A+j5p
	 qQcUWwdf/ocmUdW9TbLOI3cQFFOO5t0wddSAtYhA+ptLTXVyirIJSAW3F0oYuCvlhAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277110;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IwMnOqjIzSza5hg4tPw7aOZkYiLz1BBqFJX+t1gClT8=;
	b=K5gdycFlU7PnI2+bR4qVEhxx/z9Asr5r0HJkJmIt3r4/HeTEhEIomwaX7n2A0wgXCY88
	 2dkB/+bHNjtTgYDpqfnt7enJXkm/3yZH/ZjpYWbOCaVYHAF0A+p+b5jINbxXutOQfnt+V
	 ac3BOz4HE1jbu40E8TEsTf4fz+fVqHjF52Be+FpnrbmLDkQpW/7PUAECtqhquqDCZXkOd
	 PXQagbWH++zk35NIRzH4vyhV81+lZhYzlf5Zu9WAI9RJZErN82GiuS9dH59vbec3ron7N
	 arcPbuttbGl15p2VNxed5La5V6MhBSJg4X9pb79SHkvWAqkDvLTJ+IwmyxAc5fRCG2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oYwYIV/R";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2356B606A69B
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 19:38:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oYwYIV/R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA45E1F01564;
	Mon, 14 Dec 2026 19:38:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797277110;
	bh=IwMnOqjIzSza5hg4tPw7aOZkYiLz1BBqFJX+t1gClT8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=oYwYIV/RaVsml1zeylYRM3Dhgk+zjc2UX1RObZ5IOE0OQA2+eNNMMFKH2YCTufeZA
	 c8OX6akRLujIDmCmZ+edgUi8yIu5twYDcWAsHjmU7ObhJ1N8s4upIRjmnUUIPoxR7c
	 CNVPQv3bCmtyn5a+d4K27lJ02O7i8nUXBLEPGCF0K8CWfF4G2IEBzZfhF2SA6DAOh+
	 xepBehKYwzfBmM2tGTDJ6lQb+cVHSBRPiby9qC7HSYycOyvk7yFn+mhLh8Vqf3KJAF
	 wDG2dJXetMwngoG/+YZC3gH1GDr1QtDGFj71MmSACUIpn4EihEI4+b5ry/fDqDyJoP
	 tbkGDmSFTlL4A==
Message-ID: <sashiko-outbox-269361@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 10/18] selftests/liveupdate: Add a test driver for
 PCI Live Update
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Matlack" <dmatlack@google.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261214182938.3188494-11-dmatlack@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-11-dmatlack@google.com>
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
Date: Mon, 14 Dec 2026 19:38:28 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] liveupdate: luo_session_release() leaks session when finish
  fails on close
- [Medium] selftests/liveupdate: host-kernel KDIR and unconditional
  TEST_GEN_MODS_DIR
- [Medium] selftests/liveupdate: lupt_driver allows unbinding preserved
  PCI devices
- [Medium] selftests/liveupdate: lupt_preserve() omits device_lock and
  binding check
- [Medium] selftests/liveupdate: lupt_can_finish() wedges session on
  failed retrieve
- [Medium] selftests/liveupdate: lupt_init() exposes interfaces before
  PCI register
- [Low] selftests/liveupdate: lockless pdev->driver read in
  lupt_get_bound_device()
--

commit 89d7cd0c0c31aec42c151deeacd729f1ba2275c7
Author: David Matlack <dmatlack@google.com>

selftests/liveupdate: Add a test driver for PCI Live Update

This commit adds the luo_pci_test_driver kernel module under
tools/testing/selftests/liveupdate/modules/ along with its userspace
interface header and build wiring so PCI Live Update selftests can preserve
and retrieve PCI devices across kexec.

> diff --git a/tools/testing/selftests/liveupdate/Makefile b/tools/testing/=
selftests/liveupdate/Makefile
> index 98982cd236a4a..82e7ea3f9314f 100644
> --- a/tools/testing/selftests/liveupdate/Makefile
> +++ b/tools/testing/selftests/liveupdate/Makefile
> @@ -16,6 +16,8 @@ TEST_GEN_PROGS_EXTENDED +=3D luo_stress_files
> =20
>  TEST_FILES +=3D do_kexec.sh
> =20
> +TEST_GEN_MODS_DIR :=3D modules
> +
>  include ../lib.mk
>  include lib/libliveupdate.mk
> =20
> diff --git a/tools/testing/selftests/liveupdate/modules/Makefile b/tools/=
testing/selftests/liveupdate/modules/Makefile
> new file mode 100644
> index 0000000000000..6efbbd21ecc5d
> --- /dev/null
> +++ b/tools/testing/selftests/liveupdate/modules/Makefile
> @@ -0,0 +1,20 @@
> +# SPDX-License-Identifier: GPL-2.0
> +#
> +# Kernel modules used by the Live Update selftests.
> +
> +TESTMODS_DIR :=3D $(realpath $(dir $(abspath $(lastword $(MAKEFILE_LIST)=
))))
> +KDIR ?=3D /lib/modules/$(shell uname -r)/build
> +
> +obj-m +=3D luo_pci_test_driver.o
> +
> +# Ensure that KDIR exists, otherwise skip the compilation
> +modules:
> +ifneq ("$(wildcard $(KDIR))", "")
> +	$(Q)$(MAKE) -C $(KDIR) modules M=3D$(TESTMODS_DIR)
> +endif

[Severity: Medium]
Will this break building the liveupdate selftest on hosts whose running
kernel predates PCI Live Update or during out-of-tree O=3D builds?

TEST_GEN_MODS_DIR is set unconditionally, and modules/Makefile defaults KDIR
to /lib/modules/$(uname -r)/build while ignoring O=3D passed by
tools/testing/selftests/Makefile.  During standard make kselftest-all or
out-of-tree O=3D builds, kbuild either compiles against the host kernel hea=
ders
(which lack linux/liveupdate.h and linux/pci_liveupdate.h) or mixes host
sources with the target O=3D directory, and also fails when kernel modules =
have
not been built yet.

Deriving KDIR from O or the kernel source tree and gating TEST_GEN_MODS_DIR
on $(wildcard $(KDIR)/Module.symvers), as tools/testing/selftests/mm/Makefi=
le
does, avoids both problems.

> diff --git a/tools/testing/selftests/liveupdate/modules/luo_pci_test_driv=
er.c b/tools/testing/selftests/liveupdate/modules/luo_pci_test_driver.c
> new file mode 100644
> index 0000000000000..6a7f578535980
> --- /dev/null
> +++ b/tools/testing/selftests/liveupdate/modules/luo_pci_test_driver.c

[ ... ]

> +/* Returns a reference to a device bound to this driver, or NULL. */
> +static struct pci_dev *lupt_get_bound_device(u32 domain, u16 bdf)
> +{
> +	struct pci_dev *pdev;
> +
> +	pdev =3D pci_get_domain_bus_and_slot(domain, PCI_BUS_NUM(bdf),
> +					   bdf & 0xff);
> +	if (!pdev)
> +		return NULL;
> +
> +	if (READ_ONCE(pdev->driver) !=3D &lupt_driver) {
> +		pci_dev_put(pdev);
> +		return NULL;
> +	}
> +
> +	return pdev;
> +}

[Severity: Low]
Can reading pdev->driver without device_lock(&pdev->dev) here race with
local_pci_probe() and pci_device_remove()?

local_pci_probe() writes pci_dev->driver with a plain store before calling
lupt_probe() (and clears it on failure), so this causes a KCSAN data race
and lets lupt_retrieve() or lupt_ctl_ioctl() observe the device as bound
while probe is still running or about to fail:

CPU0 (bind)                      CPU1 (retrieve + finish)
local_pci_probe()
  device_lock(&pdev->dev)
  pci_dev->driver =3D &lupt_driver
  lupt_probe()
    devm_kzalloc() ...
                                 lupt_retrieve()
                                   lupt_get_bound_device()
                                     READ_ONCE(pdev->driver)
                                 lupt_finish()
                                   pci_liveupdate_finish(pdev)
    pci_liveupdate_is_incoming()   <-- incoming already cleared

In that interleaving, lupt_probe() records incoming_at_probe as false for an
incoming-preserved device.  Taking device_lock(&pdev->dev) around the
pdev->driver check, as lupt_device_ioctl() does, serializes cleanly with
probe and remove.

[ ... ]

> +static int lupt_preserve(struct liveupdate_file_op_args *args)
> +{
> +	struct pci_dev *pdev =3D args->file->private_data;
> +	int ret;
> +
> +	ret =3D pci_liveupdate_preserve(pdev);
> +	if (ret)
> +		return ret;
> +
> +	args->serialized_data =3D (u64)pci_domain_nr(pdev->bus) << 16 |
> +				pci_dev_id(pdev);
> +	return 0;
> +}

[Severity: Medium]
Can lupt_preserve() preserve a PCI device after it has been unbound from
lupt_driver, bound to another driver, or removed?

lupt_ctl_ioctl() checks pdev->driver only when creating the device fd, and
lupt_preserve() calls pci_liveupdate_preserve(pdev) without taking
device_lock(&pdev->dev) or verifying that pdev is still bound to lupt_driver
and present.  Because pci_liveupdate_preserve() does not validate driver
binding or presence, preserving through a stale fd can preserve another
driver's device or a removed device, triggering pci_WARN() in
pci_liveupdate_cleanup_device() and panic() in
pci_check_all_devices_released().

[ ... ]

> +static bool lupt_can_finish(struct liveupdate_file_op_args *args)
> +{
> +	return args->retrieve_status > 0;
> +}

[Severity: Medium]
Does returning false from lupt_can_finish() expose a session leak in
luo_session_release() when an incoming session fd is closed?

This is the first in-tree liveupdate_file_ops.can_finish callback that can
return false.  When userspace retrieves an incoming session and closes the
fd before all files have been retrieved, __fput() ignores the -EBUSY
returned by luo_session_release(), leaving session->retrieved set to true:

kernel/liveupdate/luo_session.c:luo_session_release() {
    ...
	if (session->retrieved) {
		int err =3D luo_session_finish_one(session);

		if (err) {
			pr_warn("Unable to finish session [%s] on release\n",
				session->name);
			return err;
		}
		sh =3D &luo_session_global.incoming;
	}
    ...
}

Because nothing clears session->retrieved, luo_session_retrieve() rejects
any later retrieval with -EINVAL, permanently leaking the luo_session, its
luo_file list, the module reference taken in luo_file_deserialize_one(), and
the incoming PCI FLB state.

> +static void lupt_finish(struct liveupdate_file_op_args *args)
> +{
> +	pci_liveupdate_finish(args->file->private_data);
> +}

[Severity: Medium]
Can a single failed lupt_retrieve() permanently wedge the incoming session
so it can never finish?

If lupt_retrieve() returns -ENODEV because the PCI device is not yet bound,
luo_retrieve_file() latches luo_file->retrieve_status to that error and
returns the cached error on all later calls without retrying lupt_retrieve(=
).
Since lupt_can_finish() requires args->retrieve_status > 0,
LIVEUPDATE_SESSION_FINISH and luo_session_release() then fail with -EBUSY
permanently, blocking all other files in the session from finishing and
pinning the module refcount.

Because args->serialized_data already encodes the domain and BDF,
lupt_finish() could fall back to pci_get_domain_bus_and_slot() when
args->file is NULL instead of blocking finish in lupt_can_finish().

[ ... ]

> +	ret =3D pcim_enable_device(pdev);
> +	if (ret)
> +		return ret;
> +
> +	pci_set_master(pdev);
> +	pci_set_drvdata(pdev, ldev);
> +
> +	pci_info(pdev, "Bound to %s device\n",
> +		 ldev->incoming_at_probe ? "incoming-preserved" :
> +					   "non-preserved");
> +	return 0;
> +}
> +
> +static struct pci_driver lupt_driver =3D {
> +	.name =3D LUO_PCI_TEST_DRIVER,
> +	.probe =3D lupt_probe,
> +};

[Severity: Medium]
Should lupt_driver prevent unbinding from outgoing-preserved and
incoming-preserved PCI devices?

drivers/pci/liveupdate.c requires drivers not to unbind between
pci_liveupdate_preserve() and pci_liveupdate_unpreserve(), or between
probe() and pci_liveupdate_finish() in the incoming kernel.  With no .remove
callback or unbind protection here, a sysfs unbind, rmmod before incoming
session deserialization, or device removal runs devres pcim_disable_device()
and clears PCI_COMMAND_MASTER on preserved hardware; removing a preserved
device also triggers pci_WARN() in pci_liveupdate_cleanup_device() and
panic() in pci_check_all_devices_released().

> +static int __init lupt_init(void)
> +{
> +	int ret;
> +
> +	ret =3D liveupdate_register_file_handler(&lupt_fh);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D pci_liveupdate_register_flb(&lupt_fh);
> +	if (ret)
> +		goto err_unregister_fh;
> +
> +	ret =3D misc_register(&lupt_miscdev);
> +	if (ret)
> +		goto err_unregister_flb;
> +
> +	ret =3D pci_register_driver(&lupt_driver);
> +	if (ret)
> +		goto err_deregister_misc;

[Severity: Medium]
Can registering lupt_fh and lupt_miscdev before pci_register_driver() cause
a module use-after-free if a later registration fails?

While lupt_init() runs in MODULE_STATE_COMING, try_module_get(THIS_MODULE)
succeeds if another task opens /dev/luo_pci_test_driver or deserializes an
incoming session referencing lupt_fh.  If a later step in lupt_init() fails,
do_init_module() frees the module without waiting for the module refcount to
reach zero:

CPU0 (insmod)                    CPU1 (open /dev/luo_pci_test_driver)
do_init_module()
  lupt_init()
    misc_register(&lupt_miscdev)
                                 misc_open()
                                   fops_get(&lupt_ctl_fops)
                                     try_module_get(THIS_MODULE)
    pci_register_driver() -> err
    misc_deregister(...)
  do_init_module() fail path
    free_module(mod)
                                 lupt_ctl_ioctl()  <-- use-after-free

Exposing lupt_fh before pci_register_driver() also lets a concurrent
lupt_retrieve() fail with -ENODEV and latch a negative retrieve_status.
Registering lupt_driver first and lupt_miscdev last closes the miscdevice
use-after-free window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214182938.3188=
494-1-dmatlack@google.com?part=3D10
